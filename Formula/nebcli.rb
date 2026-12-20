# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.79.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.79.1/nebcli_6.79.1_darwin_all.tar.gz"
    sha256 "73ac8af1fc96ea835f1db49e937d5ed50e7b15be00241718fb272998b69ccc55"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.79.1/nebcli_6.79.1_linux_arm64.tar.gz"
      sha256 "dfbc9b02bee0e65882e316c6bfbdf2249d7a1cdc7d7190a6ffab67af06913a0b"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.79.1/nebcli_6.79.1_linux_amd64.tar.gz"
      sha256 "97f5186ac8c17e28f44e276ba103e9539690b149c599b0a47bf631c2ba76cb08"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
