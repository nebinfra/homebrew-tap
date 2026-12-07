# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.53.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.53.0/nebguard_5.53.0_darwin_all.tar.gz"
    sha256 "8484bb9b4096db40fbf593bb636185020bc23569fab16fa4de06fcf67b76e7a6"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.53.0/nebguard_5.53.0_linux_arm64.tar.gz"
      sha256 "74e2e00f7375b0be2aa4ce47f0baaa4ac58878778eb1e7e36ae11b3bf87f7ab4"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.53.0/nebguard_5.53.0_linux_amd64.tar.gz"
      sha256 "6fa82e384bffb4a02b1ab9b599f5f35f69d6323a6f9cb0c4daf74fe6ac954ea9"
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
