# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.71.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.71.0/nebguard_5.71.0_darwin_all.tar.gz"
    sha256 "e917ed59f23026d1bd637a5dfaf17cd31760a1c41ba9a7c6f0f3b3cd465b5e1f"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.71.0/nebguard_5.71.0_linux_arm64.tar.gz"
      sha256 "31ab89f902eed54f6d5e49c554b840ea34dafc0435574b1becb469b5d9ffd19a"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.71.0/nebguard_5.71.0_linux_amd64.tar.gz"
      sha256 "97c0f4db051f293cb469208cc5315de436f62d1c3f6e86c3e5de0ab9f020d215"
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
