# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.62.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.62.0/nebguard_5.62.0_darwin_all.tar.gz"
    sha256 "7f434b9b590dc0b99e3bcc993764ef02afeaa36175577b708060b448a845918d"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.62.0/nebguard_5.62.0_linux_arm64.tar.gz"
      sha256 "3c89c01dfeaabddf458252a0dd41900d8a0565b960a19f3a270bfb22d6353367"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.62.0/nebguard_5.62.0_linux_amd64.tar.gz"
      sha256 "83137926984cfd2acf51656aaa1ff9df44b9abfd773ac52d739f18530ee4c233"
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
