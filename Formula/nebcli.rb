# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.68.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.68.0/nebcli_6.68.0_darwin_all.tar.gz"
    sha256 "0a1a0578cf3b6339a4a7b26fba29c1e524a45ced007856a72dd90f37516418fd"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.68.0/nebcli_6.68.0_linux_arm64.tar.gz"
      sha256 "ada254727901f3517f1b0c13c7560a3cf90ca9818d9e52303d2d3a2e78f4aad2"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.68.0/nebcli_6.68.0_linux_amd64.tar.gz"
      sha256 "cd667b580b35d296b33961e79efa9760e7241b197596030571a39c8acfdddf78"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
