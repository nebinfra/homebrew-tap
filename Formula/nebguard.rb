# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.69.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.69.1/nebguard_5.69.1_darwin_all.tar.gz"
    sha256 "5dd44ccf94e0495f8ea2bf28f009f27dc5e07130abd6aa7f87537ae9dbf40b71"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.69.1/nebguard_5.69.1_linux_arm64.tar.gz"
      sha256 "cc08d2f6979446721435f5c895cb74146c6d316fcd4d1dc7e6f13ec3ce83a469"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.69.1/nebguard_5.69.1_linux_amd64.tar.gz"
      sha256 "0893c712c9c1279c2ffad639a01744e176655e89afbbe1969cdb54f25fc2af31"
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
