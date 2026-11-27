# typed: false
# frozen_string_literal: true
# Auto-updated by the Truzt release pipeline. DO NOT EDIT.
class Truzt < Formula
  desc "Truzt — secure mesh network client."
  homepage "https://truzt.lk/"
  version "2.10.0"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.intel?
      url "https://pkgs.truzt.lk/release/v2.10.0/truzt_2.10.0_darwin_amd64.tar.gz"
      sha256 "088ef51a4504e98a29ebdf07349ca27da3a3a6c61e3a26d85f02c3bcfa52666e"
      define_method(:install) { bin.install "truzt" }
    end
    if Hardware::CPU.arm?
      url "https://pkgs.truzt.lk/release/v2.10.0/truzt_2.10.0_darwin_arm64.tar.gz"
      sha256 "4726128473dea4e2b40c88a569b70e94f1b651c50ef26da92d88fa32bcfedd60"
      define_method(:install) { bin.install "truzt" }
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://pkgs.truzt.lk/release/v2.10.0/truzt_2.10.0_linux_amd64.tar.gz"
      sha256 "2003da0aafa94cfe9086b139f5d785fc322a876afae2e108f6c9495858990f2b"
      define_method(:install) { bin.install "truzt" }
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://pkgs.truzt.lk/release/v2.10.0/truzt_2.10.0_linux_arm64.tar.gz"
      sha256 "8e90d8a556c8fba5f0687c9b52bcc3b66597a2f4b84d7007298dd857402ececc"
      define_method(:install) { bin.install "truzt" }
    end
  end

  test do
    system "#{bin}/truzt version"
  end
end
