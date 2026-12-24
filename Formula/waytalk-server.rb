# WayTalk server for self-hosting: `waytalk` (every service in one process) and
# `waytalk-provision` (creates each service's schema and login role on Postgres).
# Written by the DevOps pkgs.dynlab.dev publisher from deployments/pkgs/homebrew/waytalk-server.rb
# on every WayTalk server release. Do not edit by hand: the next release overwrites it.
class WaytalkServer < Formula
  desc "WayTalk team chat server (all services in one process)"
  homepage "https://github.com/Dynamic-Labs-AI/WayTalk-Engine"
  version "0.5.0"
  livecheck do
    url "https://pkgs.dynlab.dev/waytalk/server/release/latest/version"
    regex(/(\d+(?:\.\d+)+)/i)
  end

  on_macos do
    on_arm do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.5.0/waytalk_0.5.0_darwin_arm64.tar.gz"
      sha256 "9f4ed2acda101a0a3feaf46c82e303584441fd0d78225f1c49a83a4d5a3224ff"
    end
    on_intel do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.5.0/waytalk_0.5.0_darwin_amd64.tar.gz"
      sha256 "a5f6932214681e3192908a342106b549cc02a739b002eba9578cacea639adfbc"
    end
  end

  on_linux do
    on_arm do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.5.0/waytalk_0.5.0_linux_arm64.tar.gz"
      sha256 "2c9c54fffab31ed7aa77686b69bdbba7e20be0a9e55fdf67aa0daffa3f664fe2"
    end
    on_intel do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.5.0/waytalk_0.5.0_linux_amd64.tar.gz"
      sha256 "12cdeae69b011a12d7b8fe46040502635ab8e159925898f268d586347bf13cbc"
    end
  end

  def install
    bin.install "waytalk", "waytalk-provision"
  end

  test do
    assert_path_exists bin/"waytalk"
    assert_path_exists bin/"waytalk-provision"
  end
end
