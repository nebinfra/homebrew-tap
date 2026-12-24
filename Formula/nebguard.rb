# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.66.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.66.2/nebguard_5.66.2_darwin_all.tar.gz"
    sha256 "b4cbef296122d5d3f4216b43a1c9f4bab7aee445e552633808cba0e66944fb4f"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.66.2/nebguard_5.66.2_linux_arm64.tar.gz"
      sha256 "2dd109d39d4079a9f49d550ebd6b12179cbf84452cd4e4b34880b40d650e4f2d"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.66.2/nebguard_5.66.2_linux_amd64.tar.gz"
      sha256 "e7aa6cbbcd024fd4fef9dbc3bfa39bff732375be08e5ec966fb9448cf9fa7cc7"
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
