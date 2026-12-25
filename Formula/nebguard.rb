# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.66.4"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.66.4/nebguard_5.66.4_darwin_all.tar.gz"
    sha256 "a641f71faf5e03b07454686db23c9e25c2efcbbc37da4bdb36dd39cb1ef52f21"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.66.4/nebguard_5.66.4_linux_arm64.tar.gz"
      sha256 "f5fb5fe47b730b9351a21f0cbd1280a5bb0488dd6a077590ee8f26a950fbd799"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.66.4/nebguard_5.66.4_linux_amd64.tar.gz"
      sha256 "7ceaad1020d56659bc4c4664ee8948db4edce924cad366249c9dfa6f21d68696"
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
