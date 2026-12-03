# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.62.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.62.0/nebcli_6.62.0_darwin_all.tar.gz"
    sha256 "86d4b9bb6c17d7a2e0800ff26504fd5a2a0bb12310062ee6c4f07cfa74082dd9"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.62.0/nebcli_6.62.0_linux_arm64.tar.gz"
      sha256 "ba92ca532950488f4b064d72d678cf654ec8df771896a52eb6581da11d50860a"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.62.0/nebcli_6.62.0_linux_amd64.tar.gz"
      sha256 "756865a98a414d1d272f91fb12e863a45f9bb8740b7d4dac38a3467f0faead50"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
