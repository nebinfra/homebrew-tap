# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.69.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.69.0/nebcli_6.69.0_darwin_all.tar.gz"
    sha256 "5ea282599ebf4bec76f3843d0a54befa19068c3fa4aa126ec67f9b2170520054"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.69.0/nebcli_6.69.0_linux_arm64.tar.gz"
      sha256 "54baeee27fee5ba1c8656b11ec52aa84e1271b363b4603df4e99ee116422fc9d"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.69.0/nebcli_6.69.0_linux_amd64.tar.gz"
      sha256 "167db0e669aac5408812ebdd71425a14026b5c32373d986f474ce2c158cf1752"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
