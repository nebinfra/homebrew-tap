# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.83.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.83.0/nebcli_6.83.0_darwin_all.tar.gz"
    sha256 "abb5ba90777cfd5c3ddc7304e9541282809ab6ae1427ccdce8ae4b6cd333880e"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.83.0/nebcli_6.83.0_linux_arm64.tar.gz"
      sha256 "0ddfdf519d565c6164c6b1a717fe6bb24893f51a83ec02c7c1d5be8f0aa77059"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.83.0/nebcli_6.83.0_linux_amd64.tar.gz"
      sha256 "b1b10c7b70859c325b2375cb82b208325599f510b1ff02b7c0fe068cd7b264ef"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
