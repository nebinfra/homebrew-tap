# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.71.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.71.1/nebguard_5.71.1_darwin_all.tar.gz"
    sha256 "28f37d673b754b3df5590283675e695a6efddf0365ad9c1cf2bfbdc7238df3b6"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.71.1/nebguard_5.71.1_linux_arm64.tar.gz"
      sha256 "b6aa763dd996086df74a3780f1fcbcdc04bf33a99dbe8ab00396aaa107a0b3cb"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.71.1/nebguard_5.71.1_linux_amd64.tar.gz"
      sha256 "3961c3d0f6e383308f0f28fa2eb8731b8ced50fd420385ac26e7228a464c440e"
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
