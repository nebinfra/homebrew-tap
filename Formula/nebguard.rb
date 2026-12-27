# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.69.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.69.0/nebguard_5.69.0_darwin_all.tar.gz"
    sha256 "622bb0c8bafb3f3047bce8d2197c8975d5682b57d91c1aa779259feb30cd9eaf"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.69.0/nebguard_5.69.0_linux_arm64.tar.gz"
      sha256 "6f34464fca769027a8da74ecf2ef2d0e82cd5edab15d1f94f359bfb4f9104e6f"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.69.0/nebguard_5.69.0_linux_amd64.tar.gz"
      sha256 "a93f64662694ce35fcc76b5a1290297e2cb4d323e83b95033e998d1d869c42fe"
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
