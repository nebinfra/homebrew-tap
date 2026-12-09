# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.57.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.57.1/nebguard_5.57.1_darwin_all.tar.gz"
    sha256 "4f8346ea375bb407d89629834f527efa65d947f9dd3a6c4518907dd62481986f"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.57.1/nebguard_5.57.1_linux_arm64.tar.gz"
      sha256 "cf672aa550f1d94dab35ef5445d178f511f98affeec73739c55eb695140f14e4"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.57.1/nebguard_5.57.1_linux_amd64.tar.gz"
      sha256 "53de899ccaa9d23ef4710e8511cf88800703f392e2ed1e93b8fb86ed79c2e113"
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
