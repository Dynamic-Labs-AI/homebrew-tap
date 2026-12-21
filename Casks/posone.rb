# PosOne, the till of the PosOne point of sale (desktop app with the sidecar inside), for Linux.
# Written by the PosOne-Desktop-Client release (docs/release.md 4). Do not edit by hand.
cask "posone" do
  version "1.1.0-rc.6"
  sha256 x86_64_linux: "fe428eb2b648da5efdd68a9138180f83fd27a3b55fc69401018ec237c40f90a2"

  on_linux do
    url "https://pkgs.dynlab.dev/posone/release/desktop/v#{version}/PosOne_#{version}_amd64.AppImage"

    depends_on arch: :x86_64

    app_image "PosOne_#{version}_amd64.AppImage", target: "PosOne.AppImage"

    caveats <<~EOS
      Give the till its USB receipt printer once (it is then /dev/posone-printer):
        curl -fsSLO https://pkgs.dynlab.dev/posone/release/desktop/v#{version}/install-printer-rule.sh
        sudo sh install-printer-rule.sh
    EOS
  end

  name "PosOne"
  desc "Point of sale till for parts shops, parts warehouses and garages (Linux)"
  homepage "https://pkgs.dynlab.dev/posone/release/desktop/latest/version"
end
