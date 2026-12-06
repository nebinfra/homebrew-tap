# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.65.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.65.0/nebcli_6.65.0_darwin_all.tar.gz"
    sha256 "4276c026dcdb0b6009bbe09f512ef1f02f9c0a724608f70e7de4cae239a7fb16"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.65.0/nebcli_6.65.0_linux_arm64.tar.gz"
      sha256 "d928241149200af0550efda8acb5d4c96ea6ae214d914a7b34f4a7f93e164b8d"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.65.0/nebcli_6.65.0_linux_amd64.tar.gz"
      sha256 "f880dd4818b3c28164ab848a672738381a9cadf29fa4bb8503c48957e5216704"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
