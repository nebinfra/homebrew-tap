# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.57.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.57.0/nebguard_5.57.0_darwin_all.tar.gz"
    sha256 "ef05796086a48842de361da4d0f1241dedf2d56540ad304dce1c9e9c1638924c"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.57.0/nebguard_5.57.0_linux_arm64.tar.gz"
      sha256 "620b649bf81911a93d8b3cb69d11403429869593ea4676e3b32ae5d3d26ba33a"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.57.0/nebguard_5.57.0_linux_amd64.tar.gz"
      sha256 "afca3cb67fbd9439a697505a4fbd147ae960af849ea5e312d1584cfd99d36faa"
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
