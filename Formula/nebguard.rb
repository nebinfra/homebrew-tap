# typed: false
# frozen_string_literal: true

class Nebguard < Formula
  desc "nebguard command-line tool"
  homepage "https://github.com/nebinfra/nebguard-dist"
  version "5.66.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.66.0/nebguard_5.66.0_darwin_all.tar.gz"
    sha256 "7461a645b249acaed57bf47711adb8b31d9ef8b67cc37fdc387052bcb899cff8"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.66.0/nebguard_5.66.0_linux_arm64.tar.gz"
      sha256 "c8210f24327ae1591a254680739fc7e9b4a0fc4c81fe51be847897cf173eb15e"
    else
      url "https://github.com/nebinfra/nebguard-dist/releases/download/v5.66.0/nebguard_5.66.0_linux_amd64.tar.gz"
      sha256 "7b43a331ea249ce54d8ebbd279bd87a1d935d29a34696f1f1b7b43a913c6d8bd"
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
