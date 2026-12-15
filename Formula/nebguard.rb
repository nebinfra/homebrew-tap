# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.61.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.61.0/nebguard_5.61.0_darwin_all.tar.gz"
    sha256 "f292ca498900c878ad2c102eae479ef2041a69c5c28e26f9c2a93b0508fc421e"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.61.0/nebguard_5.61.0_linux_arm64.tar.gz"
      sha256 "580d4020a247d24dce1bee93ee6ccc81ce8ffc0dd13a6800bd64f1b0a3ab4dae"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.61.0/nebguard_5.61.0_linux_amd64.tar.gz"
      sha256 "e75fc7585f9cfb504316da324b3a73a78de52a7283166b5f547a8c52cd9f1769"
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
