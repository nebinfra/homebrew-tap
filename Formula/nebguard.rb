# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.48.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.48.0/nebguard_5.48.0_darwin_all.tar.gz"
    sha256 "82c688f02905dad311663b585566dcc8c2d356e4f25536cb0e0d6f73ddcf1e78"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.48.0/nebguard_5.48.0_linux_arm64.tar.gz"
      sha256 "a46149d082f97d2e658ccf408c83c99004ba232552b65d614fc29f3d90b05db8"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.48.0/nebguard_5.48.0_linux_amd64.tar.gz"
      sha256 "cf155804fb86240ae4893f66318560c635f61f5ba8b8558a1b2ea0e59e8a073d"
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
