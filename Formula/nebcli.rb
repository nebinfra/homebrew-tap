# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.85.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.85.2/nebcli_6.85.2_darwin_all.tar.gz"
    sha256 "f6fb984783e7595de130f955643742d0b11569977817b4a7a33fbd595f3a0f7b"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.85.2/nebcli_6.85.2_linux_arm64.tar.gz"
      sha256 "e2dd5468159fb15fb30d8a259f7562dcb68089a13ee8791e832ae8fecd2d82c3"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.85.2/nebcli_6.85.2_linux_amd64.tar.gz"
      sha256 "8cca7a5380c3f4da2a0a5980e9450745168295319c63187135200cec8582a41b"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
