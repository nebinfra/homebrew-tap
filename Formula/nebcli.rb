# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.78.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.78.0/nebcli_6.78.0_darwin_all.tar.gz"
    sha256 "fd9b304f96cc0be409a3166110c5561e68defe1323f6d3ab573a76c1a077e07f"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.78.0/nebcli_6.78.0_linux_arm64.tar.gz"
      sha256 "a1c5f624e9369651cde1648cf93b66d3f2bd0e2eb87195db58391df108ab10b0"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.78.0/nebcli_6.78.0_linux_amd64.tar.gz"
      sha256 "cace52e003c93cb9b07aeb2d718530cfe88008bccc6e56b971b0286ba0dc717e"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
