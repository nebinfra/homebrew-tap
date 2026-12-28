# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.69.3"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.69.3/nebguard_5.69.3_darwin_all.tar.gz"
    sha256 "c77213081afcc095e50ba757d35bdb454b7e1f4feeedee52c62d56f4a2c6a4e5"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.69.3/nebguard_5.69.3_linux_arm64.tar.gz"
      sha256 "befdce73c9617d436f30cc8d69eddeebf9fd2aa61759c87c9636ddcdb5166b41"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.69.3/nebguard_5.69.3_linux_amd64.tar.gz"
      sha256 "15fdc2bc1cbb8d1abac15d58dd2096b99680ce9531b2e4b45f883498fb36449a"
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
