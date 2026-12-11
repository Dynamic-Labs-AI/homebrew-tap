# WayTalk desktop: team chat, calls and huddles (macOS).
# Written by the DevOps pkgs.dynlab.dev publisher from deployments/pkgs/homebrew/waytalk.rb
# on every WayTalk desktop release. Do not edit by hand: the next release overwrites it.
cask "waytalk" do
  arch arm: "arm64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "3bf59868987cf69ae34bade3d70fb00cfac197b8e76d9c8bb0bbb29fdab30a9e",
         intel: "7a4434c92f4cbf85b57c4e17ec25bfc1585fda586510ce76623a003a12cd4246"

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
