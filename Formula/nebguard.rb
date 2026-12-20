# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.65.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.65.0/nebguard_5.65.0_darwin_all.tar.gz"
    sha256 "b62f2e97676e6010f44260be2c208326bb90b66ddb44dbdced2baff7b0013530"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.65.0/nebguard_5.65.0_linux_arm64.tar.gz"
      sha256 "4e763b2fdc4ba01f528c55228f296784516c6059fbc3ca7d2c6abc8662d7eb75"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.65.0/nebguard_5.65.0_linux_amd64.tar.gz"
      sha256 "9c6baff2f4b1e1a72e4b61618936de494e2fbe7d625de540a6729459827ad102"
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
