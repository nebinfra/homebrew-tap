# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.70.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.70.0/nebguard_5.70.0_darwin_all.tar.gz"
    sha256 "3cb9bf692bc2fdf5689e81f3bf53986b9d2556b8018345247d81406d80189dc0"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.70.0/nebguard_5.70.0_linux_arm64.tar.gz"
      sha256 "20898637cd0eeda399ed5c3d3310050195b021d578e25ffe93d613945c823cd5"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.70.0/nebguard_5.70.0_linux_amd64.tar.gz"
      sha256 "fc2a7eb6704607735abef2ec024e4e39601280f6a50c741a0a859e1d77c10038"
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
