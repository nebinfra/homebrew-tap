# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.54.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.54.0/nebguard_5.54.0_darwin_all.tar.gz"
    sha256 "07e4b51865610ca2d710841062c531ac3b835bdc3b3f02fc81b267569e94e9b2"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.54.0/nebguard_5.54.0_linux_arm64.tar.gz"
      sha256 "4500789e8871a7895d27828ba2d0bfedfeabdce1cce9015792f33bb89a5464c3"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.54.0/nebguard_5.54.0_linux_amd64.tar.gz"
      sha256 "7ecf3aa84b61a36f4b7602b2bc73484f6ea4f4c7e6914f04c2b8ec8c4b22e5c9"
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
