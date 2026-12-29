# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.69.4"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.69.4/nebguard_5.69.4_darwin_all.tar.gz"
    sha256 "b4f93a8935cec2f14e590e729258970020f19b9f1bbeed3baa6596b48d59769e"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.69.4/nebguard_5.69.4_linux_arm64.tar.gz"
      sha256 "9bd90dfb76545d3a1b6c5f0910b5215a76f3b781221c92c56aed6970b7639a3f"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.69.4/nebguard_5.69.4_linux_amd64.tar.gz"
      sha256 "ffde882ace91aa9ce181987685d3bdc7ac350097b190cef407a1a53f17df6a6f"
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
