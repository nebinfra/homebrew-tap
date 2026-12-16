# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.61.4"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.61.4/nebguard_5.61.4_darwin_all.tar.gz"
    sha256 "3fc40e8cdde59cf4ff4b20c2368b10f5d09d7ede9babc57efbd52a4050c12ba3"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.61.4/nebguard_5.61.4_linux_arm64.tar.gz"
      sha256 "fe80f00579c3d51dec4c9c0981b4466bf7d7ff0e36108539a7d94025081ab1bb"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.61.4/nebguard_5.61.4_linux_amd64.tar.gz"
      sha256 "c38b9240af9bb14a6c0bf0314e39bf4b24cae26eae86a9dac029a7276f16568c"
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
