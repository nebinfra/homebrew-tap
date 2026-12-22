# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.65.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.65.2/nebguard_5.65.2_darwin_all.tar.gz"
    sha256 "1626042f5299e3f2e0b5b74b7009f4644ae3683b99b4178200a419f823062399"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.65.2/nebguard_5.65.2_linux_arm64.tar.gz"
      sha256 "d354e6d65d8b606c3eb3f7263a9b6cf7f51f2ae55cda8aae2a0a3c0d3e1df736"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.65.2/nebguard_5.65.2_linux_amd64.tar.gz"
      sha256 "e844d60eb635a0b4ec132106a35c1d5795540a57116220cf50184313fdefeee3"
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
