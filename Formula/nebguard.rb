# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.58.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.58.0/nebguard_5.58.0_darwin_all.tar.gz"
    sha256 "63f1d829e4b33a5badf1af2eb14e0187e14771f01530e6f39fbec07d65d421cb"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.58.0/nebguard_5.58.0_linux_arm64.tar.gz"
      sha256 "6740163ddfbeaae3d0302b71ed95c0dca02e25db6bebac8d392e0acc18caddfa"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.58.0/nebguard_5.58.0_linux_amd64.tar.gz"
      sha256 "ffb5cda9d6dd4c2f9c02e14b3e665ea227705ff9a00f3244060681f37ff04676"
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
