# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.49.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.49.1/nebguard_5.49.1_darwin_all.tar.gz"
    sha256 "62ab6daaf6cfebafe6b7635ee7b023fd62c0abb59dab308e80afc8e7b9f1c1e9"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.49.1/nebguard_5.49.1_linux_arm64.tar.gz"
      sha256 "8db6943bead879ac18e494e17ed301ea66e69b0568076a00fe453022bda7e9d3"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.49.1/nebguard_5.49.1_linux_amd64.tar.gz"
      sha256 "186903a16b17e61cb655a98fd9bb3c9b66d0e3238ea647b70c9ff31d588e1f9e"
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
