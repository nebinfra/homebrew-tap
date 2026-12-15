# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.71.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.71.0/nebcli_6.71.0_darwin_all.tar.gz"
    sha256 "e4aef3cf20a9403a951132a38ebc7e1208351e04e5c6cb6d1a556d5f7af6e596"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.71.0/nebcli_6.71.0_linux_arm64.tar.gz"
      sha256 "b87ad3951b7bab8c8a87a4daae7d86a16d62fd4c595c54ffc7461ebfa547a1e6"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.71.0/nebcli_6.71.0_linux_amd64.tar.gz"
      sha256 "fe0de3abeb5e02328a6dff98d9c83f959b2252cb4bf072fe504328c2a4e6f28a"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
