# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.85.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.85.0/nebcli_6.85.0_darwin_all.tar.gz"
    sha256 "d4044e4d6a50b93ffc85a463b43de44975bb15f031af5f93d422650862b57756"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.85.0/nebcli_6.85.0_linux_arm64.tar.gz"
      sha256 "17406e7e1e65c9cac3b602cdabcb8bdef1f5abe3348e7d373e2c00237b48e145"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.85.0/nebcli_6.85.0_linux_amd64.tar.gz"
      sha256 "7465b97436de3093a065cacc79abd8b95e80b9dd0d19860fc718aedf91a4203d"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
