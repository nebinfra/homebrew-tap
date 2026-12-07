# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.56.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.56.0/nebguard_5.56.0_darwin_all.tar.gz"
    sha256 "0e70fd0bda3021c0358b6fb1ec3a9664e3d19e50bdc2bc80043b5cca8771470f"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.56.0/nebguard_5.56.0_linux_arm64.tar.gz"
      sha256 "76273bd0cc606b13d271461e857fa31cea8c5b53ecbe109e0852a1482048f882"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.56.0/nebguard_5.56.0_linux_amd64.tar.gz"
      sha256 "8ee5f139a7634aac96422c78afc602d26f115f532f7bc129fae6b2404370feb9"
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
