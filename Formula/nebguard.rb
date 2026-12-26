# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.68.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.68.1/nebguard_5.68.1_darwin_all.tar.gz"
    sha256 "04e07643c7f7ce45148c8d2e81bc8d1ec2f886569f75bc8b560ee25244ea54e8"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.68.1/nebguard_5.68.1_linux_arm64.tar.gz"
      sha256 "84276fac7edbfdd2521b650462001beac0a2c36807c263abed8fb2216c3364bf"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.68.1/nebguard_5.68.1_linux_amd64.tar.gz"
      sha256 "4ff5f06c7f077c3af7ce5cd61cdab0b514ada4658b8b4950de9c3d63f909f6ea"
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
