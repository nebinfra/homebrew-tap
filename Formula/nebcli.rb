# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.63.3"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.63.3/nebcli_6.63.3_darwin_all.tar.gz"
    sha256 "a0660d957841666e40ef06050b6490e18680ca59ddcbaaaf240bcb53c41716a1"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.63.3/nebcli_6.63.3_linux_arm64.tar.gz"
      sha256 "c4519c4ad9e5375077de34f380a28cf27746684190babacc2343bd56d7d38336"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.63.3/nebcli_6.63.3_linux_amd64.tar.gz"
      sha256 "184c63b8aa01a39479cfefaa3c07d49e62fac29067bb4d05897a541280b0f479"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
