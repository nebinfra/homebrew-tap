# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.63.4"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.63.4/nebguard_5.63.4_darwin_all.tar.gz"
    sha256 "c7ba68e9b55a559d9e2a023c1a01cb223545492903167341b68dbe5d5cbfb7df"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.63.4/nebguard_5.63.4_linux_arm64.tar.gz"
      sha256 "7f49f04a4065b85c3407a92ba902bd0e21caa64a1b8bad6863b05cc28e3cb44c"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.63.4/nebguard_5.63.4_linux_amd64.tar.gz"
      sha256 "ff3e4a9f3c739d761bbec8d25b7b040bbb7aa71d06beb275c1eda95691d2ccd7"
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
