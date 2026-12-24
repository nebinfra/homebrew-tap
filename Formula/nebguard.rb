# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.66.3"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.66.3/nebguard_5.66.3_darwin_all.tar.gz"
    sha256 "82cc8da5760a4e1c082403b1065ff97c77e8c6a6618d0cee9017e3fb16d6d0ed"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.66.3/nebguard_5.66.3_linux_arm64.tar.gz"
      sha256 "1b200a83071f7c4dbf65ea965592f8b3abd37bd0745b89aecbc31245d0a5d503"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.66.3/nebguard_5.66.3_linux_amd64.tar.gz"
      sha256 "947ddc11a6a2807997e6024823659ff43ec031fd852541ef5e9c231ffbddd749"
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
