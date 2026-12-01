# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.61.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.61.0/nebcli_6.61.0_darwin_all.tar.gz"
    sha256 "bd80b1e7f36b1af929ab85f9bcce3f76a1d3b088e547ed7d78ba9174c3827e6e"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.61.0/nebcli_6.61.0_linux_arm64.tar.gz"
      sha256 "4b6fe0dd45526838dc8b106d508183e134418618501f6fd4fe97180d8f689d73"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.61.0/nebcli_6.61.0_linux_amd64.tar.gz"
      sha256 "fae494dabc91bdd327ce9f28dbf6b9de7cf8a117241a05e17cbd681310f3fbb8"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
