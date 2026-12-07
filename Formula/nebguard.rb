# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.54.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.54.2/nebguard_5.54.2_darwin_all.tar.gz"
    sha256 "6cd45feb47b84091ac14d4bc89cf5bc15ceafc801a1886d7b1eac6052c01e112"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.54.2/nebguard_5.54.2_linux_arm64.tar.gz"
      sha256 "950ed07a41edb4bc63043e5b045ed6a760f6ffd1ce7a08458bd80719a4669e73"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.54.2/nebguard_5.54.2_linux_amd64.tar.gz"
      sha256 "fdb516178002f163917b6fe922f488eba4ca70ba67d0304fbc7a78002bb692f2"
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
