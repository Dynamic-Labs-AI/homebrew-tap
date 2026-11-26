# typed: false
# frozen_string_literal: true
# Auto-updated by the Truzt release pipeline. DO NOT EDIT.
class Truzt < Formula
  desc "Truzt — secure mesh network client."
  homepage "https://truzt.lk/"
  version "2.9.6"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.intel?
      url "https://pkgs.truzt.lk/release/v2.9.6/truzt_2.9.6_darwin_amd64.tar.gz"
      sha256 "acf49983dbf335f2d8a1a9df3d061fdb772c61c10c68d557e19080b65c7eba1c"
      define_method(:install) { bin.install "truzt" }
    end
    if Hardware::CPU.arm?
      url "https://pkgs.truzt.lk/release/v2.9.6/truzt_2.9.6_darwin_arm64.tar.gz"
      sha256 "543598648c64da270f9cc1673007cd59dc6e798c101dbd518705137afd3d5bac"
      define_method(:install) { bin.install "truzt" }
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://pkgs.truzt.lk/release/v2.9.6/truzt_2.9.6_linux_amd64.tar.gz"
      sha256 "ce64030017f51d96ead276f5d058b9a5d944f44035e9cac4fb06fdeea2a9748c"
      define_method(:install) { bin.install "truzt" }
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://pkgs.truzt.lk/release/v2.9.6/truzt_2.9.6_linux_arm64.tar.gz"
      sha256 "36e871491f7bad47a4bd015c841da7c2f5d6975a293d2d5bf72bcd3adfdfea5a"
      define_method(:install) { bin.install "truzt" }
    end
  end

  test do
    system "#{bin}/truzt version"
  end
end
