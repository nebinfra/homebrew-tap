# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.47.9"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.9/nebguard_5.47.9_darwin_all.tar.gz"
    sha256 "ae867c37595697f27712d71c322d6cb942519d25b4f8894e192b8ffe3b21d6b4"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.9/nebguard_5.47.9_linux_arm64.tar.gz"
      sha256 "f7894b6faca4ea9c6fd0768102d61387258178b3bb2d285867de3fc3740a4ec5"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.9/nebguard_5.47.9_linux_amd64.tar.gz"
      sha256 "b8eb5baa9f145a6a4697f388ed401ea0b4e0e0bf42f8ed7134b380d4833667b5"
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
