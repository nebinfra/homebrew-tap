# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.60.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.60.0/nebguard_5.60.0_darwin_all.tar.gz"
    sha256 "d3b237e3da8443406af94eedb9ce0bc43ff017c2e1f4729606dbdb81ff050f21"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.60.0/nebguard_5.60.0_linux_arm64.tar.gz"
      sha256 "f69c62550e7810858f1a1958b4a2fcfc33f626d7837c8426439ae07a9215e42a"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.60.0/nebguard_5.60.0_linux_amd64.tar.gz"
      sha256 "8eb30f4fb64d2b85fe45e5b90a53abc66fcefcba41dc5918a77cd93f20e55295"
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
