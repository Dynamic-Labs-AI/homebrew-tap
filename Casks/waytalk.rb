# WayTalk desktop: team chat, calls and huddles (macOS).
# Written by the DevOps pkgs.dynlab.dev publisher from deployments/pkgs/homebrew/waytalk.rb
# on every WayTalk desktop release. Do not edit by hand: the next release overwrites it.
cask "waytalk" do
  arch arm: "arm64", intel: "x64"

  version "0.4.5"
  sha256 arm:   "13e241c51736e068f5ef4e1471903a36a8d71fcdc0448f470fe5d6a860434d14",
         intel: "6869397490d51220c133032f5467db16e000c2f135edd4cf999e0da07a16d7ba"

  url "https://pkgs.dynlab.dev/waytalk/release/v#{version}/WayTalk-#{version}-mac-#{arch}.dmg"
  name "WayTalk"
  desc "Team chat, calls and huddles"
  homepage "https://waytalk.dynlab.dev/"

  livecheck do
    url "https://pkgs.dynlab.dev/waytalk/release/latest/version"
    regex(/(\d+(?:\.\d+)+)/i)
  end

  # WayTalk updates itself; `brew upgrade --greedy` also works
  auto_updates true
  depends_on :macos

  app "WayTalk.app"

  # legacy flight block: still supported for third-party taps (Homebrew 7); no install step strips quarantine
  postflight do
    # signed ad hoc, not notarized yet: drop the quarantine flag, as the install script does
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/WayTalk.app"]
  end

  zap trash: [
    "~/Library/Application Support/waytalk-desktop",
    "~/Library/Caches/dev.dynlab.waytalk*",
    "~/Library/Logs/waytalk-desktop",
    "~/Library/Preferences/dev.dynlab.waytalk.plist",
    "~/Library/Saved Application State/dev.dynlab.waytalk.savedState",
  ]
end
