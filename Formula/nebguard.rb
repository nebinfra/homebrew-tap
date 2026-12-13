# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.59.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.59.0/nebguard_5.59.0_darwin_all.tar.gz"
    sha256 "01083165b8881b9590e9ccfd8bf7f702adf779f7e24c67f87effbf3be1b4213a"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.59.0/nebguard_5.59.0_linux_arm64.tar.gz"
      sha256 "da7896ce81df05d4db93497c4e170bd9c5d62593e03b467511f93a2df739de20"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.59.0/nebguard_5.59.0_linux_amd64.tar.gz"
      sha256 "a50c71215908cd7ad1096c26fdf29cfc970ce2249b526dfc77aedde97c2de4bc"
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
