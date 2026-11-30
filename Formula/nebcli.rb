# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.59.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.59.1/nebcli_6.59.1_darwin_all.tar.gz"
    sha256 "e31a21c48352296826d0a7437e7e77fc8dafc8d282739441fa3f035412403b6d"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.59.1/nebcli_6.59.1_linux_arm64.tar.gz"
      sha256 "88796d08f0a5ec79420b1432111b17960d1bb0a001fd579fdc2c557869812b42"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.59.1/nebcli_6.59.1_linux_amd64.tar.gz"
      sha256 "638a5a35aba8a535922f895be0d53424c69d0265b263e6d5362ed0e3dba21ebd"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
