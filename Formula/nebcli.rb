# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.82.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.82.0/nebcli_6.82.0_darwin_all.tar.gz"
    sha256 "345a679081fbf27367786df0a9f0b2582c8f9b0f4eae4558240bc84df354fe8a"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.82.0/nebcli_6.82.0_linux_arm64.tar.gz"
      sha256 "26e40c4ec1fddf1ca6055f54648867fea3e39976b30194e5c10e9001bb98d1ae"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.82.0/nebcli_6.82.0_linux_amd64.tar.gz"
      sha256 "402c29d3f1d2dca3b83ec31c66997da72cceab3e4a0dcf8bfcf42e30f8abca9e"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
