# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.54.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.54.1/nebguard_5.54.1_darwin_all.tar.gz"
    sha256 "b3c24f415fedc9ff98ea0d259b1b829effcc08022c6d47f1892fe8a01dc74d24"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.54.1/nebguard_5.54.1_linux_arm64.tar.gz"
      sha256 "967110fceb1fe1df9e26dae67fa9b4a45ad88f0e37ac152ffe7264b9587fea0c"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.54.1/nebguard_5.54.1_linux_amd64.tar.gz"
      sha256 "8b810cd42169e8478b7db6cc41ec1e90dfc99de4ada9cc3ebaa7775dfd63d172"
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
