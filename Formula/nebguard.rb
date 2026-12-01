# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.47.8"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.8/nebguard_5.47.8_darwin_all.tar.gz"
    sha256 "894776dd3ff92b444b2a7003b9fce496483324cd9e32c78e13f62d18f8961b71"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.8/nebguard_5.47.8_linux_arm64.tar.gz"
      sha256 "679f02bf0b2bcd4092cf70c61e847e5b030389c565c95b1e6e23260dad9c325d"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.8/nebguard_5.47.8_linux_amd64.tar.gz"
      sha256 "306804c0a496aa74b726919024f65074d16b288fc58f9615d36e46d4f39b4e5d"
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
