# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.74.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.74.1/nebcli_6.74.1_darwin_all.tar.gz"
    sha256 "feccb4f984d60cd3a615cacd69070698479f471a4a82148715d0c4c518c457a3"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.74.1/nebcli_6.74.1_linux_arm64.tar.gz"
      sha256 "671aa1c5b2644aff694c2c2dcdec7bd397e8ca3080981d88f4fcb980ee87ba11"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.74.1/nebcli_6.74.1_linux_amd64.tar.gz"
      sha256 "fdda54900950e978b7678696c9cf813d8246cb40678a45dddc8e6296bc5907e2"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
