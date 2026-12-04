# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.63.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.63.0/nebcli_6.63.0_darwin_all.tar.gz"
    sha256 "96d3915bf9d5afdfc0290f04e4af455449713261ff44fab04110cc54ef133fdf"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.63.0/nebcli_6.63.0_linux_arm64.tar.gz"
      sha256 "f206cdf71fbeb199770b323bbb24a1ad657b3bfe67284d105a61aabc065a9f76"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.63.0/nebcli_6.63.0_linux_amd64.tar.gz"
      sha256 "8ecb72b6dd03b70ad5354a56438a91d3cbe45425ab7d06818b26a1902b0e6e6d"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
