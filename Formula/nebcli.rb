# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.61.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.61.2/nebcli_6.61.2_darwin_all.tar.gz"
    sha256 "fc6b2a177671e581fd3cc11e2aa2ecff1ba295e5922ff08f4690dc2b7057f463"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.61.2/nebcli_6.61.2_linux_arm64.tar.gz"
      sha256 "3b5d5766ed08e7feb4431af5712ed1a3235b04d05c277c50f79bceb787e1a407"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.61.2/nebcli_6.61.2_linux_amd64.tar.gz"
      sha256 "c3c5701e6970890a328d71aab37e3e4d41b84b4281f2f53986b55ad0058b2fb1"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
