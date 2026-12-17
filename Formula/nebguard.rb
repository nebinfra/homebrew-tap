# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.63.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.63.2/nebguard_5.63.2_darwin_all.tar.gz"
    sha256 "a59a226ca0a2c2a2ef18a0fea70a0c1cba42d2b9b8c157a497c9f5ac95717d3e"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.63.2/nebguard_5.63.2_linux_arm64.tar.gz"
      sha256 "a5197b8160e4608e1ad51cc4de138fd92382360f29c48f5d0ea5458dcd57e217"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.63.2/nebguard_5.63.2_linux_amd64.tar.gz"
      sha256 "01403429813d07c37dca660254f3552f2fe5c08018b4b97aa26db693cc050942"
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
