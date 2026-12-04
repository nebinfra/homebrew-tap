# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.63.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.63.1/nebcli_6.63.1_darwin_all.tar.gz"
    sha256 "f2ff284efdd8bace6d1b06b9f3bcc163e0157c079a5a9b3f679d37759342d311"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.63.1/nebcli_6.63.1_linux_arm64.tar.gz"
      sha256 "b5e221e6c4b0f78cf83b07eed776efdef67de02c5ff8915ea678665b0c0c3683"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.63.1/nebcli_6.63.1_linux_amd64.tar.gz"
      sha256 "f868af36731284a712d4cd04665089b2876c34d354d01cfbee1b0892369ffbf0"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
