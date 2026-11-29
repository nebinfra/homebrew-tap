# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.54.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.54.1/nebcli_6.54.1_darwin_all.tar.gz"
    sha256 "41285cfb0b7d8c4968f056b7537808bffb2f550492f2b5ea4f713d05fa65e715"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.54.1/nebcli_6.54.1_linux_arm64.tar.gz"
      sha256 "4a2ee46596a78d51dbcf646b45955e19e00fa35d64a74d6e07aa67154e4f9d57"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.54.1/nebcli_6.54.1_linux_amd64.tar.gz"
      sha256 "7975ba26554b1183c69c2cefbc34fa76fcfaa187e4a71122dd7d9911b67b07e4"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
