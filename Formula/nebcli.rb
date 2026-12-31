# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "8.0.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.0.1/nebcli_8.0.1_darwin_all.tar.gz"
    sha256 "a23a5e41651aba500571d516078ff0f23c36e2dae817de78a92cc34da36883be"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.0.1/nebcli_8.0.1_linux_arm64.tar.gz"
      sha256 "90ba18f2442b39a3f6397b25c5a9a4f1103a8635a5f7eb9e01372ba2ee93ebf7"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.0.1/nebcli_8.0.1_linux_amd64.tar.gz"
      sha256 "fbb04c6be4b90cdc6d967c1ca2e293d0734097a69b997a7cf357db94c9402d67"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
