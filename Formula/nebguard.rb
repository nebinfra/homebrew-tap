# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.66.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.66.1/nebguard_5.66.1_darwin_all.tar.gz"
    sha256 "8ed092f475c9a18fd6bf048609f13bebb6816f3684d510d94074bdafcd1ca331"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.66.1/nebguard_5.66.1_linux_arm64.tar.gz"
      sha256 "2c098682219bc4fb7a7cf78363d897f27ff951318d3ecb36512394d0a0c5f796"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.66.1/nebguard_5.66.1_linux_amd64.tar.gz"
      sha256 "5c6c1b11f639fef521b5e60d084daebf217981f94fba278821b671be5ac1e725"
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
