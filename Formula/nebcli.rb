# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.73.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.73.0/nebcli_6.73.0_darwin_all.tar.gz"
    sha256 "b6fcf1859f00748ba7a79cc250435721e7feb808c8289a2a1ce135ce5c62fef1"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.73.0/nebcli_6.73.0_linux_arm64.tar.gz"
      sha256 "de73d711e724ee847b182a8e3e3054d1fc6b930b28249e0a43c2493128cc6eec"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.73.0/nebcli_6.73.0_linux_amd64.tar.gz"
      sha256 "8b7020dd5420117b2e46eab36565992d62db3959618aeeee46626c74549e7e18"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
