# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.68.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.68.2/nebguard_5.68.2_darwin_all.tar.gz"
    sha256 "e3701ad86e415e4895a392add212b0e4d769949f6d82e0847dd7bba1188f56f9"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.68.2/nebguard_5.68.2_linux_arm64.tar.gz"
      sha256 "9e120a02e92836f3ab7cf34dbad694633c1aaabbaf5465a637ef4d298d8a8b50"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.68.2/nebguard_5.68.2_linux_amd64.tar.gz"
      sha256 "b37a4040f6dd8206eaba3b259cfd50cfb86c8b3584dd59d2cebd5151ffa38c4b"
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
