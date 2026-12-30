# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "7.0.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v7.0.0/nebcli_7.0.0_darwin_all.tar.gz"
    sha256 "087543dafcc7ca94f8dec03d0ff9fb36581769473fbb2a197cb59274c0768758"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v7.0.0/nebcli_7.0.0_linux_arm64.tar.gz"
      sha256 "9641870bccb188219043fbd878f73ff04b1c22bcd2b7873ef74d72ff19f49a05"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v7.0.0/nebcli_7.0.0_linux_amd64.tar.gz"
      sha256 "5e12a6488c138540aaac2c92f6d89897a7c423192883f436d4aa41ea889b0beb"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
