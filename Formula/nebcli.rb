# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.89.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.89.0/nebcli_6.89.0_darwin_all.tar.gz"
    sha256 "029dad4d60453f725ab9e7eeadc8043677547d535a629498f07be1b2af3870c1"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.89.0/nebcli_6.89.0_linux_arm64.tar.gz"
      sha256 "8a9e575c9220c4fff60d82cd5cf416fc14b7262c8a53e77864815ec178289821"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.89.0/nebcli_6.89.0_linux_amd64.tar.gz"
      sha256 "7d631c84a99b55bf5b076eba3a8afdd66f2be52f8818da4f53f9a7b90ad79525"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
