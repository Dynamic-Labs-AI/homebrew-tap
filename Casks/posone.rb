# PosOne, the till of the PosOne point of sale (desktop app with the sidecar inside).
# Written by the PosOne-Desktop-Client release (docs/release.md 4). Do not edit by hand.
cask "posone" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.0-rc.7.1"
  sha256 arm:          "8aefab3593c7447f199c9b959a231ae8c8e9b96021d22aee6b0176fe87d6f32f",
         intel:        "6a549a2c514cf532d85ac4cbc6eb6cc9d2475c51613d8591efad6c2b4a9ced06",
         x86_64_linux: "1674d60ec8bff14a9080bc8afcbbbb11c65e461d139b496ad0d8fc96d66b94f9"

  on_macos do
    url "https://pkgs.dynlab.dev/posone/release/desktop/v#{version}/PosOne_#{version}_#{arch}.dmg"

    app "PosOne.app"

    uninstall quit: "com.dynamiclabs.posone.till"
  end
  on_linux do
    url "https://pkgs.dynlab.dev/posone/release/desktop/v#{version}/PosOne_#{version}_amd64.AppImage"

    depends_on arch: :x86_64

    app_image "PosOne_#{version}_amd64.AppImage", target: "PosOne.AppImage"
  end

  name "PosOne"
  desc "Point of sale till for parts shops, parts warehouses and garages"
  homepage "https://pkgs.dynlab.dev/posone/release/desktop/latest/version"

  postflight_steps do
    # Release candidates ship without Apple's notarisation (engine D224); clear Gatekeeper's quarantine so the
    # till opens. Best-effort, as Truzt's cask.
    on_macos do
      run "/usr/bin/xattr",
          args:           ["-dr", "com.apple.quarantine", "{{appdir}}/PosOne.app"],
          must_succeed:   false,
          writable_paths: ["{{appdir}}/PosOne.app"]
    end
  end
end
