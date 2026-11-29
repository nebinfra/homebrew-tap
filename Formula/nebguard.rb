# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.47.6"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.6/nebguard_5.47.6_darwin_all.tar.gz"
    sha256 "ee7e4f7ea5f85575777b31b4121ef6460d65e33c4c4f5893dab35e9ca084376e"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.6/nebguard_5.47.6_linux_arm64.tar.gz"
      sha256 "fec47919905b404dae6b5e7b0cf7d3944373018b63fa52078ce80347ba01cff8"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.47.6/nebguard_5.47.6_linux_amd64.tar.gz"
      sha256 "78cc25453d878848175c9d3c94f1260a94bc23840c8521ba316317c8664668bc"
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
