# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.86.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.86.0/nebcli_6.86.0_darwin_all.tar.gz"
    sha256 "5f2fff05cb9c4aa4bb46187ea50085992270eb57064db4e95cb5e747d121943f"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.86.0/nebcli_6.86.0_linux_arm64.tar.gz"
      sha256 "dec010e30d6a9f4ff1090f5c4f1c480ee4d646e11b6b9acfd59f6d6e76ba6a9a"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.86.0/nebcli_6.86.0_linux_amd64.tar.gz"
      sha256 "ae2d2c48c7dd31066e359e4e3c761140276d2ed9317c65637901d755c3790264"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
