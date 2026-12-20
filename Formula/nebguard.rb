# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.65.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.65.1/nebguard_5.65.1_darwin_all.tar.gz"
    sha256 "f130f213f9a9b8672161cdfaea13d3937568036aa27d051ce1d1d8dbe9ae7759"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.65.1/nebguard_5.65.1_linux_arm64.tar.gz"
      sha256 "76de834772dc65729f347e4ae2e02699a423921e939923a7f29c8765a9bca94c"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.65.1/nebguard_5.65.1_linux_amd64.tar.gz"
      sha256 "667b406bb7b2c1ce42619f53b4fc5a5ea5a901896a672eba6c2b0261829054ad"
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
