# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.47.7"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.7/nebguard_5.47.7_darwin_all.tar.gz"
    sha256 "ab2a22a237d8a714d2486c28f0673cc3979a2ec04b83875cddb6697072fbcdf1"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.7/nebguard_5.47.7_linux_arm64.tar.gz"
      sha256 "e26c4378839c30a8b6207a9b212b15b211f5ac10ac66b6b0dfc0701cbd168d7c"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.7/nebguard_5.47.7_linux_amd64.tar.gz"
      sha256 "525654b3c0b4a13a37e9bf39e4598431313a8d8d021ea45859a1fec1a7ddad16"
    end
  end

  def install
    bin.install "nebguard"
  end

  test do
    system "#{bin}/nebguard", "version"
  end

  def caveats
    <<~EOS
      Wire NebGuard into your AI CLI:
        nebguard setup claude-code   # Claude Code
        nebguard setup codex-cli     # Codex CLI
      
    EOS
  end
end
