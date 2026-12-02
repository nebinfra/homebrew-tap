# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.61.3"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.61.3/nebcli_6.61.3_darwin_all.tar.gz"
    sha256 "4080066c3b3c7799516f8c49e78da8f1b972c15f22188f7a67795b9e2d3f14b8"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.61.3/nebcli_6.61.3_linux_arm64.tar.gz"
      sha256 "471dc628922d56c9b91544f636c2c0e604b63371fb67b40a119106676a738329"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.61.3/nebcli_6.61.3_linux_amd64.tar.gz"
      sha256 "d371ce614c4517454c79212a04aee5a44b43d04ca54d805959da701dd85e0b5a"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
