# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.63.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.63.1/nebguard_5.63.1_darwin_all.tar.gz"
    sha256 "7881697624a1419eb5e92ad76721ff6c17003fe49b5e3cfe7d96719e61cd2f59"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.63.1/nebguard_5.63.1_linux_arm64.tar.gz"
      sha256 "d0ed2177fafa062bb90af99f9434e9dfa88f0714aa08ae78e68493066a1eafee"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.63.1/nebguard_5.63.1_linux_amd64.tar.gz"
      sha256 "75c8ac00e2dd5d9949bc737ad1d0288bc2ce6c891bed9d80ffcfb554c85e4f3c"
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
