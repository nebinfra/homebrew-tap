# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.61.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.61.1/nebguard_5.61.1_darwin_all.tar.gz"
    sha256 "4ea014cbfe04244c39be0f11970fa728550ad0699b6b6dcfa32925b0c28ab4c6"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.61.1/nebguard_5.61.1_linux_arm64.tar.gz"
      sha256 "789d3418bb505a15977e5908afb7dde6d45ff26f43fc7e94821ed5af03742bbd"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.61.1/nebguard_5.61.1_linux_amd64.tar.gz"
      sha256 "57f9cf8ca2d4196037397ac5c5548be1f3c45604455da2aee041e8c0c57dac53"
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
