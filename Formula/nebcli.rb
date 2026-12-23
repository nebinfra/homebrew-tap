# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.85.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.85.1/nebcli_6.85.1_darwin_all.tar.gz"
    sha256 "3c0ce68288c6c1d79ce0cf2176c7c235fa9397633d81d0573bd7244aad2c05e0"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.85.1/nebcli_6.85.1_linux_arm64.tar.gz"
      sha256 "ebada85e28e307d28e5d12611b978fff3aeafde924cb647a1bb00c87e6b12453"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.85.1/nebcli_6.85.1_linux_amd64.tar.gz"
      sha256 "f85b0ed04c1c6580b3ad4a45785454e94f080c4a1902353af007f4d44f3272d7"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
