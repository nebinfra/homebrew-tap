# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.60.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.60.2/nebcli_6.60.2_darwin_all.tar.gz"
    sha256 "84666d3307fb1721fdd22052cbb83239c082ad8b379da22cd7f7fca4fdcfade8"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.60.2/nebcli_6.60.2_linux_arm64.tar.gz"
      sha256 "8cb93c02bee608d116db6ea99ba3f0780833cb88959ddde2d8e5073d760301a3"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.60.2/nebcli_6.60.2_linux_amd64.tar.gz"
      sha256 "fe1867efcfe3ce1db2ada08379becc44ca767b618e3e800bd3b96f670fe1d44a"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
