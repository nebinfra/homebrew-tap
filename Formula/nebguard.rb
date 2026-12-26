# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.68.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.68.0/nebguard_5.68.0_darwin_all.tar.gz"
    sha256 "e9909bdf08c2d2bf42598121cc2d52b3b398e25cece28cf0f784b77cb6e42fc5"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.68.0/nebguard_5.68.0_linux_arm64.tar.gz"
      sha256 "05695994d54d6326a2b45f1ff3cdffddc9893c33322709cec7891ea48365693b"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.68.0/nebguard_5.68.0_linux_amd64.tar.gz"
      sha256 "c998f049eced2a1520adb750cff49a62e2571ee4620492a09d21e492d2ec76d1"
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
