# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.55.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.55.1/nebcli_6.55.1_darwin_all.tar.gz"
    sha256 "d21f001fdc541131bb6298305160fed6ec7d708ca99c67a387820e3a9ee961a5"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.55.1/nebcli_6.55.1_linux_arm64.tar.gz"
      sha256 "b20b7e6b48a28c373a96c2e19b8235bd3d6d5d65a087073ae364460612297d77"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.55.1/nebcli_6.55.1_linux_amd64.tar.gz"
      sha256 "672735c8f24a242e57e3e3a66cc74dfeef29d312d6d5068b103c7118ce6b2331"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
