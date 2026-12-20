# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.64.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.64.1/nebguard_5.64.1_darwin_all.tar.gz"
    sha256 "b0648a6313c0a49a6b3e935b1b262707b00a6ea61d067baf0f37c0fe694bdf5f"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.64.1/nebguard_5.64.1_linux_arm64.tar.gz"
      sha256 "1a705e23aa67e4521629db31c80080b0b27bb9e2d5181dcf7c415730eeeb3aa5"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.64.1/nebguard_5.64.1_linux_amd64.tar.gz"
      sha256 "b702135a34ccb022811b188650a8a01b81a948c4d5eef76efa77b4d04a1a896b"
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
