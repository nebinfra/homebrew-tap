# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.52.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.52.0/nebguard_5.52.0_darwin_all.tar.gz"
    sha256 "16c6607290bd6bc3a3fac19fe5feba0d055fd981878863c79dda21f8ad626bdb"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.52.0/nebguard_5.52.0_linux_arm64.tar.gz"
      sha256 "e2f3b80d839b4d50d819bdfe8f868d614bca85c23bf185ad2bf6143e32a33b65"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.52.0/nebguard_5.52.0_linux_amd64.tar.gz"
      sha256 "ef699864e8f8f3c9ed876ae40c3a39142d453ceb21bbc115b99b383e1c9d1d86"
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
