# WayTalk server for self-hosting: `waytalk` (every service in one process) and
# `waytalk-provision` (creates each service's schema and login role on Postgres).
# Written by the DevOps pkgs.dynlab.dev publisher from deployments/pkgs/homebrew/waytalk-server.rb
# on every WayTalk server release. Do not edit by hand: the next release overwrites it.
class WaytalkServer < Formula
  desc "WayTalk team chat server (all services in one process)"
  homepage "https://github.com/Dynamic-Labs-AI/WayTalk-Engine"
  version "0.6.0"
  livecheck do
    url "https://pkgs.dynlab.dev/waytalk/server/release/latest/version"
    regex(/(\d+(?:\.\d+)+)/i)
  end

  on_macos do
    on_arm do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.6.0/waytalk_0.6.0_darwin_arm64.tar.gz"
      sha256 "5f73e049665e311308edbcc578040ec7ecf2805493a203f73eac42d38ad2d695"
    end
    on_intel do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.6.0/waytalk_0.6.0_darwin_amd64.tar.gz"
      sha256 "609a67af2115a3402a5ae8bbce9a7b34590e8863200c31ed6052648f3a289c8b"
    end
  end

  on_linux do
    on_arm do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.6.0/waytalk_0.6.0_linux_arm64.tar.gz"
      sha256 "c419b6d0cb543a77e15eb44b29d28f8b3a81fa91879cd607193202e13e7062ac"
    end
    on_intel do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.6.0/waytalk_0.6.0_linux_amd64.tar.gz"
      sha256 "b01674bfc56975953441e7a89abff2704eea7ea804364f4f484dc7dc6de3f5fb"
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
