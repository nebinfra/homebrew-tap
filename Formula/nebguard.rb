# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.67.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.67.0/nebguard_5.67.0_darwin_all.tar.gz"
    sha256 "2c4bd5380590bd29daee6915d340082418d99605afaaa60904277d45ecad084d"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.67.0/nebguard_5.67.0_linux_arm64.tar.gz"
      sha256 "1bee56635d7ed112cbf7cfdc7938ef69c7ac4c581957dca82a518bececb2fc64"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.67.0/nebguard_5.67.0_linux_amd64.tar.gz"
      sha256 "4e22faa7a25d53503fea9c61d76c3101f3f87d6261fc5c58d1868b186d3f95ea"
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
