# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.47.10"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.10/nebguard_5.47.10_darwin_all.tar.gz"
    sha256 "581f834d9446b4571061532ae1d2abb2f9dcfea0f801a7274deff18a3f7827d6"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.10/nebguard_5.47.10_linux_arm64.tar.gz"
      sha256 "3dc6670d84945b29ff49e4ba087d15e681458c90000e8d92cfa986d93cf525ae"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.10/nebguard_5.47.10_linux_amd64.tar.gz"
      sha256 "bcb76b5ce32e9e9c2d9c887959abfa731158fdf7f3cc3d61a354d322678bfdd8"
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
