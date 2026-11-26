# typed: false
# frozen_string_literal: true
# Auto-updated by the Truzt release pipeline. DO NOT EDIT.
class Truzt < Formula
  desc "Truzt — secure mesh network client."
  homepage "https://truzt.lk/"
  version "2.9.5"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.intel?
      url "https://pkgs.truzt.lk/release/v2.9.5/truzt_2.9.5_darwin_amd64.tar.gz"
      sha256 "4f267db3bbd536d4524246f9ef9c9d01aee9bae08f61f945d209fb31db6d9fdc"
      define_method(:install) { bin.install "truzt" }
    end
    if Hardware::CPU.arm?
      url "https://pkgs.truzt.lk/release/v2.9.5/truzt_2.9.5_darwin_arm64.tar.gz"
      sha256 "db726979e5442d9efe6b14c2c9afaf7fdc09bf06e2926e300261ca1f30903392"
      define_method(:install) { bin.install "truzt" }
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://pkgs.truzt.lk/release/v2.9.5/truzt_2.9.5_linux_amd64.tar.gz"
      sha256 "224b4d91847d092d38f3689da01acf3ac68ea1164e55e56326438b698b3be544"
      define_method(:install) { bin.install "truzt" }
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://pkgs.truzt.lk/release/v2.9.5/truzt_2.9.5_linux_arm64.tar.gz"
      sha256 "f884a4ecfaa30c794bc4c0157298622063e7a1fc7f058d6e24360d9067929d93"
      define_method(:install) { bin.install "truzt" }
    end
  end

  test do
    system "#{bin}/truzt version"
  end
end
