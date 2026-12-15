# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.60.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.60.1/nebguard_5.60.1_darwin_all.tar.gz"
    sha256 "9d7ca9cd5f9d6ce2b4e2b9e35e20105b8daf1afe4b746cebf4e394c77f844cbf"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.60.1/nebguard_5.60.1_linux_arm64.tar.gz"
      sha256 "fcb04d8c8057d0a27e4b5cdeeab0fb5a69060b499df76e26b4d3fc797e5e5cd1"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.60.1/nebguard_5.60.1_linux_amd64.tar.gz"
      sha256 "860c325faf3cbba1de19476d2dd8b1fc147648f38bd8b20b64aed3d1ac996084"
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
