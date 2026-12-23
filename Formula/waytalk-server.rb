# WayTalk server for self-hosting: `waytalk` (every service in one process) and
# `waytalk-provision` (creates each service's schema and login role on Postgres).
# Written by the DevOps pkgs.dynlab.dev publisher from deployments/pkgs/homebrew/waytalk-server.rb
# on every WayTalk server release. Do not edit by hand: the next release overwrites it.
class WaytalkServer < Formula
  desc "WayTalk team chat server (all services in one process)"
  homepage "https://github.com/Dynamic-Labs-AI/WayTalk-Engine"
  version "0.4.0"
  livecheck do
    url "https://pkgs.dynlab.dev/waytalk/server/release/latest/version"
    regex(/(\d+(?:\.\d+)+)/i)
  end

  on_macos do
    on_arm do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.4.0/waytalk_0.4.0_darwin_arm64.tar.gz"
      sha256 "4b361291b094870d953513c3543a7df16fd71e098cedf4e64c29da7f925fe6c4"
    end
    on_intel do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.4.0/waytalk_0.4.0_darwin_amd64.tar.gz"
      sha256 "3f97c6cdfd26c93d79004209e33c04f16d7e5dc59870926beabff80cad1df97d"
    end
  end

  on_linux do
    on_arm do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.4.0/waytalk_0.4.0_linux_arm64.tar.gz"
      sha256 "d23f2973be423e881abd010395b91577dc07217abbb882d08f4818243cf42dc5"
    end
    on_intel do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.4.0/waytalk_0.4.0_linux_amd64.tar.gz"
      sha256 "729d9f2757396276559848b399ecf4332f3c5e6c61bdace385d1149742b1255e"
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
