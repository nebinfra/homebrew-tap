# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.69.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.69.2/nebguard_5.69.2_darwin_all.tar.gz"
    sha256 "07eba5141e31074c4aff544d2ece4d281f77efe1b5f1ed79c9a5d9f3470a95b0"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.69.2/nebguard_5.69.2_linux_arm64.tar.gz"
      sha256 "e896a0520ad4e2029a6602659ec2512699f9ab993ad1bd44c1a0820b526d4faf"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.69.2/nebguard_5.69.2_linux_amd64.tar.gz"
      sha256 "78d94ee915a3cdeaf40105dbe477d9d4ba752a7e01d8a1529bb6c6fbb4bf941b"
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
