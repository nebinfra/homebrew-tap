# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.68.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.68.1/nebcli_6.68.1_darwin_all.tar.gz"
    sha256 "ad7aa7a8e08a5f52395d031192f192f7f6f5bfaf549213a961acc6bc45453ca1"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.68.1/nebcli_6.68.1_linux_arm64.tar.gz"
      sha256 "a89a39e21c652fe1e269bab33222d433de3706409d3de0bbacdd7118b1c42d2a"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.68.1/nebcli_6.68.1_linux_amd64.tar.gz"
      sha256 "e5d0d2324c90ac3261ebede8a99df79b8d538983edfd0ce798f95c59ed6231df"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
