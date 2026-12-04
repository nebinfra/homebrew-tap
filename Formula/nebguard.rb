# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.50.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.50.0/nebguard_5.50.0_darwin_all.tar.gz"
    sha256 "91c50df98fc0940937e54059f39df0598ae93de6f9869df3f1174acf10e58e6c"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.50.0/nebguard_5.50.0_linux_arm64.tar.gz"
      sha256 "7fe2f7db8a3771d41c7adefb4c4917aa597417b0ed14d7d4229c00b8eec9450b"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.50.0/nebguard_5.50.0_linux_amd64.tar.gz"
      sha256 "31258e6a17ef59f61034c55d4c5fd75d60adcf3fa4fe0c7344d0702013e51c46"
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
