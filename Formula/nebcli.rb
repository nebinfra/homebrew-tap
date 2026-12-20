# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.79.3"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.79.3/nebcli_6.79.3_darwin_all.tar.gz"
    sha256 "99f2ae1d84caa87ccfe36e937e2a3a93acf32e3011dae0e1291032a19a5c3521"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.79.3/nebcli_6.79.3_linux_arm64.tar.gz"
      sha256 "5736817c002f11bb7310e4473820cdc67d3a90a09e7732d1298489b19265f34a"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.79.3/nebcli_6.79.3_linux_amd64.tar.gz"
      sha256 "379e855dcc97feeff3fa4b4e4c17ba0580213dc0a2a1a5492efe518146fe58e2"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
