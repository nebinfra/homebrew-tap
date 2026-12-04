# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.49.5"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.49.5/nebguard_5.49.5_darwin_all.tar.gz"
    sha256 "a5715e26993933777f7763d4595e9d805948143fd78218f9b053ec5f215a2992"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.49.5/nebguard_5.49.5_linux_arm64.tar.gz"
      sha256 "99b6301d1a937b4cc9608c6895c149462ecc00176894c4b7d726bcf276ae38ae"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.49.5/nebguard_5.49.5_linux_amd64.tar.gz"
      sha256 "d460b52ab5e06ac18524e1b9f8356bbff8d49110378edf4ece2ed9fd18f54458"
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
