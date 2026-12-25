# WayTalk server for self-hosting: `waytalk` (every service in one process) and
# `waytalk-provision` (creates each service's schema and login role on Postgres).
# Written by the DevOps pkgs.dynlab.dev publisher from deployments/pkgs/homebrew/waytalk-server.rb
# on every WayTalk server release. Do not edit by hand: the next release overwrites it.
class WaytalkServer < Formula
  desc "WayTalk team chat server (all services in one process)"
  homepage "https://github.com/Dynamic-Labs-AI/WayTalk-Engine"
  version "0.5.1"
  livecheck do
    url "https://pkgs.dynlab.dev/waytalk/server/release/latest/version"
    regex(/(\d+(?:\.\d+)+)/i)
  end

  on_macos do
    on_arm do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.5.1/waytalk_0.5.1_darwin_arm64.tar.gz"
      sha256 "035caf98e9136125defe5a679ff3e7d8c3ed61f2331dc7b7bf337ca877c7c318"
    end
    on_intel do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.5.1/waytalk_0.5.1_darwin_amd64.tar.gz"
      sha256 "7513b425eded0a4f66e39d6ba7b1dd747b1a83112f9bef0044b94ddd43a5d2e9"
    end
  end

  on_linux do
    on_arm do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.5.1/waytalk_0.5.1_linux_arm64.tar.gz"
      sha256 "49a53351d49a09b728719ef643e974b2f11ae1e0c8f3d43ee6294d6e2231f6d1"
    end
    on_intel do
      url "https://pkgs.dynlab.dev/waytalk/server/release/v0.5.1/waytalk_0.5.1_linux_amd64.tar.gz"
      sha256 "20876cf4947878e4b7cb4af0aeaa66c58f865eb8c70c639443e9bc5efaf04706"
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
