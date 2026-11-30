# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.56.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.56.1/nebcli_6.56.1_darwin_all.tar.gz"
    sha256 "c4ea2955f95e554d67a4a466f32ea5ce5bdbd8823459c80222b7cd4397581cad"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.56.1/nebcli_6.56.1_linux_arm64.tar.gz"
      sha256 "e2c549bade9a5d8c4c3e35bdcf191a5307877e199e5a64e58552688861a24f4f"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.56.1/nebcli_6.56.1_linux_amd64.tar.gz"
      sha256 "8cd5574a55f0b41622c27b001896875f40168b4a0bf0b150c64ca125327d10b0"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
