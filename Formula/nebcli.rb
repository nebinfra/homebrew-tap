# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.79.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.79.2/nebcli_6.79.2_darwin_all.tar.gz"
    sha256 "549beacd6e20fa91e9b4b55b6698ef3dfb96a116cc2b466e8d7d560a32b6dca0"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.79.2/nebcli_6.79.2_linux_arm64.tar.gz"
      sha256 "189e7ebcfc8fd630bee74676b2a820acf2a5ba067ef76b555d62354e24226c9e"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.79.2/nebcli_6.79.2_linux_amd64.tar.gz"
      sha256 "d105b7c7b091b40f2d9b1ba1373c9d0914336499ddd64ebad92a41488360f541"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
