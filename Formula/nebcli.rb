# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.54.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.54.0/nebcli_6.54.0_darwin_all.tar.gz"
    sha256 "ccb4641668e6b556348ed8258f02a40b1a15b51ece512501c73eff2371c18c1f"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.54.0/nebcli_6.54.0_linux_arm64.tar.gz"
      sha256 "a2f47d01fe2b1229a4c2c78d6f2b80bf93e614a1087b75ccc4e4b4ff48a46dcf"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.54.0/nebcli_6.54.0_linux_amd64.tar.gz"
      sha256 "551b74e4254aec3343b1ea062b5bf7074804f3a7791dcb2085df95aca352bba8"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
