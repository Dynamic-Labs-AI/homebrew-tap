# WayTalk server for self-hosting: `waytalk` (every service in one process) and
# `waytalk-provision` (creates each service's schema and login role on Postgres).
# Written by the DevOps pkgs.dynlab.dev publisher from deployments/pkgs/homebrew/waytalk-server.rb
# on every WayTalk server release. Do not edit by hand: the next release overwrites it.
class WaytalkServer < Formula
  desc "WayTalk team chat server (all services in one process)"
  homepage "https://github.com/Dynamic-Labs-AI/WayTalk-Engine"
  version "0.3.1"
  livecheck do
    url "https://pkgs.dynlab.dev/waytalk/server/release/latest/version"
    regex(/(\d+(?:\.\d+)+)/i)
  end

  on_macos do
    on_arm do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.3.1/waytalk_0.3.1_darwin_arm64.tar.gz"
      sha256 "14cf77055268eee18cde16d2d55f9af98ea522f46b616b0edddb1c7ec073aab2"
    end
    on_intel do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.3.1/waytalk_0.3.1_darwin_amd64.tar.gz"
      sha256 "258e7fa0035cecc6fef125fdf5aa056a119b8a1f7cfb17bea1152d6e77e6173c"
    end
  end

  on_linux do
    on_arm do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.3.1/waytalk_0.3.1_linux_arm64.tar.gz"
      sha256 "211206f7d75e030d0655ac5704c0bc07ef8e76988d39551f68d60c19b6a54002"
    end
    on_intel do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.3.1/waytalk_0.3.1_linux_amd64.tar.gz"
      sha256 "37b3cfe0cf2e1a8bc553eddaa7c3f11114317fef76aba0840e96a9b2dbc6de6d"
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
