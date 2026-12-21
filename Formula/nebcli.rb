# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.80.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.80.0/nebcli_6.80.0_darwin_all.tar.gz"
    sha256 "87efab55e76a2c5c56556a9454cf3c149c222d570d23536ce53f70b4eb05f8dc"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.80.0/nebcli_6.80.0_linux_arm64.tar.gz"
      sha256 "6c191318317f6f7f10682c226a7cfda174d1925bccd0ed6f33c6d35650d9a419"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.80.0/nebcli_6.80.0_linux_amd64.tar.gz"
      sha256 "289dc725f1feb4ed2893df847131900a1a758b9395f29f2de8794ae89c059a2d"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
