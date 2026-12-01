# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.59.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.59.2/nebcli_6.59.2_darwin_all.tar.gz"
    sha256 "07df592dbae9287240fbe92a44b1e8af849e2bb2282f8e3de11cbc8e3ebd0264"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.59.2/nebcli_6.59.2_linux_arm64.tar.gz"
      sha256 "b9815caa909750b2acdb37af4d0c5fc14a88fa2e3379573103c1891584b8a694"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.59.2/nebcli_6.59.2_linux_amd64.tar.gz"
      sha256 "50647ce0d5310d70747043320022d394053c6161dc3cb0c2754cd20c26d83809"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
