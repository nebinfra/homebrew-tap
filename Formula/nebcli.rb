# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.89.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.89.1/nebcli_6.89.1_darwin_all.tar.gz"
    sha256 "f75211481c7d8da387e469d34bfb3c8d564be85166f6972d0bac18b83fc8de36"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.89.1/nebcli_6.89.1_linux_arm64.tar.gz"
      sha256 "ad8aa97aa15048b919ce308f9afa0e22f71c1a84048821d4d01a430b77df0b44"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.89.1/nebcli_6.89.1_linux_amd64.tar.gz"
      sha256 "1f072828a791617c830c2535acbce229f5b4146197b7a181755cf9fe30c623bf"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
