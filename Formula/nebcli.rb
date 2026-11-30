# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.56.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.56.0/nebcli_6.56.0_darwin_all.tar.gz"
    sha256 "c83aa830e7a3636da2b25b333c8862a3d6faa46a965a477faa66d11f6d7ea291"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.56.0/nebcli_6.56.0_linux_arm64.tar.gz"
      sha256 "4532e259054a14a8fb04d360902492f0f4aaaa0239b64c47088668fba3760692"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.56.0/nebcli_6.56.0_linux_amd64.tar.gz"
      sha256 "445ede890ee451ccc28daeaca9591c3ee11315e4dc4e17dbb80fb893ffe1100b"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
