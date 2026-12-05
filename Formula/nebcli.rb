# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.63.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.63.2/nebcli_6.63.2_darwin_all.tar.gz"
    sha256 "ebc7cb76dae0ec541243c56f87f6c6a6ecd23eeb00d1a70b8b043cae2963bc9b"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.63.2/nebcli_6.63.2_linux_arm64.tar.gz"
      sha256 "3968c10e779cbcc3b41a9ffe70268da7967c9748eccde9d63a94cd4e6bea9003"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.63.2/nebcli_6.63.2_linux_amd64.tar.gz"
      sha256 "94304b9b4fe423879870ace1403039c0c6f11b9075493b2d9bb6a2ea88c1e615"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
