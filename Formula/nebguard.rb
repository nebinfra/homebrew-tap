# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.61.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.61.2/nebguard_5.61.2_darwin_all.tar.gz"
    sha256 "f4604519a040557f17900053b30a519106a635a02f1f8354a7f302cb2efb3388"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.61.2/nebguard_5.61.2_linux_arm64.tar.gz"
      sha256 "d3f891c25cffb9c70ebfd0bc680e9ce0898dd78712473d92ee1819d5e6078ddf"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.61.2/nebguard_5.61.2_linux_amd64.tar.gz"
      sha256 "8bbb010c729cb5c6f1cc1a9c67dfd52d0207eb51a0db1a44e8f09e4eccfe27fb"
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
