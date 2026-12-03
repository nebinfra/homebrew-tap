# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.49.4"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.49.4/nebguard_5.49.4_darwin_all.tar.gz"
    sha256 "24fa39174993185dfb25e1d71e42ce2a371344273eb815f865a9892600baf6ed"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.49.4/nebguard_5.49.4_linux_arm64.tar.gz"
      sha256 "4385a5e60a51da75bec5f28e52faf87e55d99923d70209001f46ef85b560eebd"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.49.4/nebguard_5.49.4_linux_amd64.tar.gz"
      sha256 "81d13fe206e746daab5cc2c212ae4f7b3da17fd8a649390583fefeb820810c88"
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
