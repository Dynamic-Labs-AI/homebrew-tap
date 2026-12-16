#!/usr/bin/env bash
# Counts the findings in <dir>: trivy-fs.json, govulncheck-*.json, gosec-*.json (one per Go module).
# Writes <dir>/counts.json (totals) and <dir>/findings.jsonl (one line per finding, for the
# Grafana per-run view) and prints a Markdown summary for $GITHUB_STEP_SUMMARY.
# Standard Dynamic Labs file (ISO-71): the same in every repo. Runs the same locally.
set -euo pipefail
d=${1:-reports}
t=$d/trivy-fs.json
[ -s "$t" ] || echo '{}' > "$t"
shopt -s nullglob
vfiles=("$d"/govulncheck-*.json)
gfiles=("$d"/gosec-*.json)

# Trivy: CVEs, secrets and failed misconfiguration checks.
jq -c '(.Results // [])[] | .Target as $f |
  ((.Vulnerabilities // [])[] | {scanner: "trivy", kind: "vulnerability", severity: .Severity, rule: .VulnerabilityID,
     title: (.Title // .PkgName), package: .PkgName, installed: .InstalledVersion, fixed: (.FixedVersion // ""), location: $f}),
  ((.Secrets // [])[] | {scanner: "trivy", kind: "secret", severity: .Severity, rule: .RuleID, title: .Title,
     package: "", installed: "", fixed: "", location: "\($f):\(.StartLine)"}),
  ((.Misconfigurations // [])[] | select(.Status == "FAIL") | {scanner: "trivy", kind: "misconfiguration", severity: .Severity,
     rule: .ID, title: .Title, package: "", installed: "", fixed: "", location: "\($f):\(.CauseMetadata.StartLine // 0)"})' \
  "$t" > "$d/findings.jsonl"

# govulncheck (-format json is a message stream): a finding whose trace starts at a
# function is one the code CALLS. One line per distinct vulnerability per module.
go_errors=0
for v in ${vfiles[@]+"${vfiles[@]}"}; do   # (empty-array safe under set -u on bash 3)
  mod=$(basename "$v" .json); mod=${mod#govulncheck-}
  if ! jq -e . "$v" >/dev/null 2>&1; then go_errors=$((go_errors + 1)); continue; fi
  jq -s -c --arg mod "$mod" '
    ([.[] | .osv? // empty] | map({key: .id, value: .summary}) | from_entries) as $sum |
    [.[] | .finding? // empty | select(.trace[0].function != null)] | unique_by(.osv)[] |
    {scanner: "govulncheck", kind: "vulnerability", severity: "CALLED", rule: .osv, title: ($sum[.osv] // ""),
     package: (.trace[-1].module // .trace[0].module // ""), installed: "", fixed: (.fixed_version // ""),
     location: ("module " + $mod + (if .trace[0].position then " " + .trace[0].position.filename + ":" + (.trace[0].position.line|tostring) else "" end))}' \
    "$v" >> "$d/findings.jsonl"
done

# gosec: HIGH and MEDIUM (only HIGH is gated).
for g in ${gfiles[@]+"${gfiles[@]}"}; do
  if ! jq -e . "$g" >/dev/null 2>&1; then go_errors=$((go_errors + 1)); continue; fi
  jq -c --arg root "$PWD/" '(.Issues // [])[] | select(.severity == "HIGH" or .severity == "MEDIUM") |
    {scanner: "gosec", kind: "code", severity: .severity, rule: .rule_id, title: .details, package: "", installed: "", fixed: "",
     location: "\(.file | ltrimstr($root)):\(.line)"}' "$g" >> "$d/findings.jsonl"
done

jq -s --argjson go_modules "${#vfiles[@]}" --argjson go_errors "$go_errors" '
  def n(f): [.[] | select(f)] | length;
  { trivy_critical:     n(.scanner == "trivy" and .severity == "CRITICAL"),
    trivy_high:         n(.scanner == "trivy" and .severity == "HIGH"),
    trivy_secrets:      n(.scanner == "trivy" and .kind == "secret"),
    govulncheck_called: n(.scanner == "govulncheck"),
    gosec_high:         n(.scanner == "gosec" and .severity == "HIGH"),
    gosec_medium:       n(.scanner == "gosec" and .severity == "MEDIUM"),
    go_modules: $go_modules, go_errors: $go_errors }' "$d/findings.jsonl" > "$d/counts.json"

echo "### Security scan"
echo ""
echo "| Check | Count |"
echo "|---|---|"
jq -r 'to_entries[] | "| \(.key) | \(.value) |"' "$d/counts.json"
echo ""
echo "Gate: trivy_critical + trivy_high + govulncheck_called + gosec_high must be 0."
[ "$go_errors" = 0 ] || echo "⚠️ $go_errors Go scan(s) could not run (build or private-module errors): see the job log."
echo ""
jq -r 'select(.severity != "MEDIUM") | "- **\(.severity)** \(.scanner) \(.rule) \(.title | .[0:90]) \(if .package != "" then "(\(.package) \(.installed) → \(if .fixed == "" then "-" else .fixed end))" else "" end) `\(.location)`"' \
  "$d/findings.jsonl" | head -80
