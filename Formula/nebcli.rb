# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.55.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.55.2/nebcli_6.55.2_darwin_all.tar.gz"
    sha256 "c97b552cd273206b9e47f685bdabefee1b21158cb5d0a479ef18ad2bf3f4bcf8"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.55.2/nebcli_6.55.2_linux_arm64.tar.gz"
      sha256 "651d27d3971df7e18a63566b2a702c36618fb6cdfa490f41af391ffd52db55c0"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.55.2/nebcli_6.55.2_linux_amd64.tar.gz"
      sha256 "4840d83a3715c37dfd0102a8383efb79bd75d18d3105baefd66cc99a3b49c237"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
