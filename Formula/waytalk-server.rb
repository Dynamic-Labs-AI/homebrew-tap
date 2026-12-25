# WayTalk server for self-hosting: `waytalk` (every service in one process) and
# `waytalk-provision` (creates each service's schema and login role on Postgres).
# Written by the DevOps pkgs.dynlab.dev publisher from deployments/pkgs/homebrew/waytalk-server.rb
# on every WayTalk server release. Do not edit by hand: the next release overwrites it.
class WaytalkServer < Formula
  desc "WayTalk team chat server (all services in one process)"
  homepage "https://github.com/Dynamic-Labs-AI/WayTalk-Engine"
  version "0.5.2"
  livecheck do
    url "https://pkgs.dynlab.dev/waytalk/server/release/latest/version"
    regex(/(\d+(?:\.\d+)+)/i)
  end

  on_macos do
    on_arm do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.5.2/waytalk_0.5.2_darwin_arm64.tar.gz"
      sha256 "142817c52b10fcb09e4146a5d81c2a5869b56b95c28ca0d43f4740b3656760b9"
    end
    on_intel do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.5.2/waytalk_0.5.2_darwin_amd64.tar.gz"
      sha256 "525374b8bdb49f12b9f710593be94b93a132d7fe062983a0c9055f940d744d66"
    end
  end

  on_linux do
    on_arm do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.5.2/waytalk_0.5.2_linux_arm64.tar.gz"
      sha256 "c002820cbe0b13fb4c5271425921e6b350281c5beacdaecfdacecd7fcc7eef8c"
    end
    on_intel do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.5.2/waytalk_0.5.2_linux_amd64.tar.gz"
      sha256 "892b27701d17e1af2186ce3f54b879ae810dcf3c860e7d50812c340ce71fb92c"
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
