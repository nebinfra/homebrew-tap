# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.61.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.61.1/nebcli_6.61.1_darwin_all.tar.gz"
    sha256 "4363a9d47b2ee1f4963160f521f03b20016632994cbbdf7b23ad5344f1e30cd3"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.61.1/nebcli_6.61.1_linux_arm64.tar.gz"
      sha256 "b295291401db7cf62a0a1dccef2e5c25503d0e75afff768dbb07cf3ff18926bb"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.61.1/nebcli_6.61.1_linux_amd64.tar.gz"
      sha256 "d975761d4476cdb24ea480036b000e4a3194fbc457551fa2eed6bd89d58b873d"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
