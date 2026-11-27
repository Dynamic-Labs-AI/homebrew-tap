# PosOne, the till of the PosOne point of sale (desktop app with the sidecar inside).
# Written by the PosOne-Desktop-Client release (docs/release.md 4). Do not edit by hand.
cask "posone" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.0-rc.7"
  sha256 arm:   "c47e28047b1a0585b169d3dc83edf72b24292b6253031653d87e1c0f47718364",
         intel: "57eca2c619d487ece69c416d46b6accb1cf072051d3b76e9941a16380a22b166"

  url "https://pkgs.dynlab.dev/posone/release/desktop/v#{version}/PosOne_#{version}_#{arch}.dmg"
  name "PosOne"
  desc "Point of sale till for parts shops, parts warehouses and garages"
  homepage "https://pkgs.dynlab.dev/posone/release/desktop/latest/version"

  app "PosOne.app"

  postflight do
    # Release candidates ship without Apple's notarisation (engine D224); clear Gatekeeper's quarantine so the
    # till opens. Best-effort, as Truzt's cask.
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/PosOne.app"],
                   must_succeed: false
  end

  uninstall quit: "com.dynamiclabs.posone.till"
end
