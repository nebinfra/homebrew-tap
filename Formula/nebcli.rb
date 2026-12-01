# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.60.4"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.60.4/nebcli_6.60.4_darwin_all.tar.gz"
    sha256 "47a977ccd7e2eecc4a953024630888ce697122129f6d4a04ea7c26ab5c6d7603"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.60.4/nebcli_6.60.4_linux_arm64.tar.gz"
      sha256 "ebdb4ebfc7b767c384b8308b83b55e559065fa87975228202df87c475e96f13d"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.60.4/nebcli_6.60.4_linux_amd64.tar.gz"
      sha256 "00ac5141d614a6cd9fab9b6356404d84f5d0c5b01d4333b525d9fdf3fc9a63a8"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
