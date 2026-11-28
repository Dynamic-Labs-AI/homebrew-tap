# typed: false
# frozen_string_literal: true
# Auto-updated by the Truzt release pipeline. DO NOT EDIT.
class Truzt < Formula
  desc "Truzt — secure mesh network client."
  homepage "https://truzt.lk/"
  version "2.11.0"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.intel?
      url "https://pkgs.truzt.lk/release/v2.11.0/truzt_2.11.0_darwin_amd64.tar.gz"
      sha256 "895d9bb9e74408d2c0572d5c6d7a5bfbfc356164d2e65bc6543d05bd3a77ea07"
      define_method(:install) { bin.install "truzt" }
    end
    if Hardware::CPU.arm?
      url "https://pkgs.truzt.lk/release/v2.11.0/truzt_2.11.0_darwin_arm64.tar.gz"
      sha256 "43cbf7e88f037ea293562a1a0eaadbac9603d26fafd5a8629daef542be5a57e1"
      define_method(:install) { bin.install "truzt" }
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://pkgs.truzt.lk/release/v2.11.0/truzt_2.11.0_linux_amd64.tar.gz"
      sha256 "4d4339c583ed804c4064d69ddfc14bc07672f1fe1f1912d9a4b3103729a2055f"
      define_method(:install) { bin.install "truzt" }
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://pkgs.truzt.lk/release/v2.11.0/truzt_2.11.0_linux_arm64.tar.gz"
      sha256 "f6ca358d6f7e5f2c3691b5e5aa77796336c87d69645b10672da90f6564d30a42"
      define_method(:install) { bin.install "truzt" }
    end
  end

  test do
    system "#{bin}/truzt version"
  end
end
