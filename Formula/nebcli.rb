# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.58.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.58.0/nebcli_6.58.0_darwin_all.tar.gz"
    sha256 "c1bd045ee22a2ba6ffdc11641a8f3f0b096b2835dfe9db3da96e6261f64d23cc"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.58.0/nebcli_6.58.0_linux_arm64.tar.gz"
      sha256 "daa975d66260e03f3985309114c3b2cfd0ff462234411a00ac2c76fa6c83eb01"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.58.0/nebcli_6.58.0_linux_amd64.tar.gz"
      sha256 "f95b9f56f878a9881b807f8d9784b1b3124c23a00b22cb8f8b479a2d134f7f9b"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
