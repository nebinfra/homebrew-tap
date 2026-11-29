# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.47.5"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.5/nebguard_5.47.5_darwin_all.tar.gz"
    sha256 "637f7a98fc837429a3fe7923180e1625077ec20b6ffaca019333f8ae1b78db9a"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.5/nebguard_5.47.5_linux_arm64.tar.gz"
      sha256 "6b5681ac73f45a5a3ad56d32ac974ae6035b95fdb8b7edacef37748db246b3f5"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.5/nebguard_5.47.5_linux_amd64.tar.gz"
      sha256 "d2b44c650d56ad7ba9fc2ec894ca63c944ab8ed6fe4cef04bfefdfb9de70cdcc"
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
