#!/usr/bin/env bash
# Publishes one scan's results (ISO-71 / ISO-72, Annex A 8.8, 8.29). Standard Dynamic Labs
# file: the same in every repo.
#   1. the raw reports to S3, kept 3 years as audit evidence:
#        s3://$SECURITY_REPORTS_BUCKET/<repo>/<tool>/<YYYY-MM-DD>/<sha7>-<run id>/
#   2. to the Watchdog Loki, for the Grafana "Security scans" dashboard:
#        {job="security-scan", repo, tool, kind="summary"}  one line of counts per run
#        {job="security-scan", repo, tool, kind="finding"}  one line per finding (max 2000)
#      Every line carries run_id, so the dashboard can show one run on its own.
#
# Usage: publish-security-report.sh <tool> <report dir> <counts.json> [findings.jsonl]
# Each half is skipped, with a notice, while its setting is missing.
#   S3:   vars.SECURITY_REPORTS_BUCKET, and AWS credentials from the OIDC step
#   Loki: secrets.WATCHDOG_CI_PUSH_TOKEN
set -euo pipefail
tool=$1 dir=$2 counts=$3 findings=${4:-}
repo=$(printf '%s' "${GITHUB_REPOSITORY#*/}" | tr '[:upper:]' '[:lower:]')
sha7=${GITHUB_SHA:0:7}
day=$(date -u +%F)
run_url="$GITHUB_SERVER_URL/$GITHUB_REPOSITORY/actions/runs/$GITHUB_RUN_ID"
s3_path=""

if [ -n "${SECURITY_REPORTS_BUCKET:-}" ]; then
  s3_path="s3://${SECURITY_REPORTS_BUCKET}/${repo}/${tool}/${day}/${sha7}-${GITHUB_RUN_ID}/"
  if aws s3 cp --recursive --only-show-errors "$dir" "$s3_path"; then
    echo "Reports: $s3_path" | tee -a "${GITHUB_STEP_SUMMARY:-/dev/null}"
  else
    echo "::warning::S3 upload failed; reports are in the workflow artifact"; s3_path=""
  fi
else
  echo "::notice::SECURITY_REPORTS_BUCKET not set: reports kept as a workflow artifact only"
fi

[ -n "${WATCHDOG_PUSH_TOKEN:-}" ] || { echo "::notice::WATCHDOG_CI_PUSH_TOKEN not set: nothing sent to Grafana"; exit 0; }

meta=$(jq -nc --arg repo "$repo" --arg tool "$tool" --arg sha "$GITHUB_SHA" --arg ref "${GITHUB_REF_NAME:-}" \
  --arg event "${GITHUB_EVENT_NAME:-}" --arg run "$run_url" --arg run_id "$GITHUB_RUN_ID" --arg s3 "$s3_path" \
  '{repo: $repo, tool: $tool, sha: $sha, ref: $ref, event: $event, run: $run, run_id: $run_id, s3: $s3}')
ts=$(date -u +%s%N)

push() { # $1 = JSON body
  local code
  code=$(printf '%s' "$1" | curl -sS -o /dev/null -w '%{http_code}' --max-time 30 -X POST \
    -H "Authorization: Bearer ${WATCHDOG_PUSH_TOKEN}" -H 'Content-Type: application/json' \
    --data-binary @- "${WATCHDOG_PUSH_URL:-https://watchdog.dynlab.dev/security-scans/push}" || echo 000)
  case "$code" in 2??) return 0 ;; *) echo "::warning::Watchdog push returned $code; the dashboard misses part of this run"; return 1 ;; esac
}

line=$(jq -c --argjson m "$meta" '. + $m' "$counts")
push "$(jq -nc --arg repo "$repo" --arg tool "$tool" --arg ts "$ts" --arg line "$line" \
  '{streams: [{stream: {job: "security-scan", repo: $repo, tool: $tool, kind: "summary"}, values: [[$ts, $line]]}]}')" \
  && echo "Counts sent to Watchdog"

if [ -n "$findings" ] && [ -s "$findings" ]; then
  total=$(wc -l < "$findings" | tr -d ' ')
  # Batches of 400 lines; each line its own nanosecond so none are de-duplicated.
  head -n 2000 "$findings" | jq -c --argjson m "$meta" '. + {run_id: $m.run_id, sha: $m.sha, ref: $m.ref, run: $m.run}' \
    | split -l 400 - "$dir/.batch-"
  i=0 sent=0
  for b in "$dir"/.batch-*; do
    n=$(wc -l < "$b" | tr -d ' ')
    # Timestamps in bash (64-bit integers): jq numbers are doubles and would round them.
    # jq -c escapes tabs inside strings, so a raw tab only ever separates the two columns.
    body=$(for ((k = 1; k <= n; k++)); do echo $((ts + i + k)); done | paste - "$b" \
      | jq -R -s -c --arg repo "$repo" --arg tool "$tool" '
        split("\n") | map(select(length > 0) | split("\t") | [.[0], (.[1:] | join("\t"))]) |
        {streams: [{stream: {job: "security-scan", repo: $repo, tool: $tool, kind: "finding"}, values: .}]}')
    push "$body" && sent=$((sent + n))
    i=$((i + n)); rm -f "$b"
  done
  echo "Findings sent to Watchdog: $sent of $total$([ "$total" -gt 2000 ] && echo " (first 2000; all are in the reports)")"
fi
