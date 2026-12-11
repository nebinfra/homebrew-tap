# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.58.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.58.1/nebguard_5.58.1_darwin_all.tar.gz"
    sha256 "28a243f4b636eb7003271b206e53d18e57fc63308cd5c3ce499b9fcb71a4b40a"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.58.1/nebguard_5.58.1_linux_arm64.tar.gz"
      sha256 "e8364aa60aa8012edbd2c7dcf6d7ff56891bbd689c2afac63c45c80003fc38c5"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.58.1/nebguard_5.58.1_linux_amd64.tar.gz"
      sha256 "bf5c4ef9e4d178f309e128236e480c338e0057909ea2a1c38f39d3f6342f5470"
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
