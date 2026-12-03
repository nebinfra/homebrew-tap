# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.49.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.49.2/nebguard_5.49.2_darwin_all.tar.gz"
    sha256 "b2a100bbac0353e65c6473e8689394b64bdc19331fb5bcae5eebabd63d7b3f48"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.49.2/nebguard_5.49.2_linux_arm64.tar.gz"
      sha256 "20e7cc5e5e146687a62f290ff36e5ad26b1ef7eac4f1f87def1e3d9c667e6c30"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.49.2/nebguard_5.49.2_linux_amd64.tar.gz"
      sha256 "c9693cb21fd9311c90099097bfbc67c1c8753b8fc5d62c2d0d154627142b87c9"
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
