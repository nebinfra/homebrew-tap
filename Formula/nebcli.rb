# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.57.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.57.0/nebcli_6.57.0_darwin_all.tar.gz"
    sha256 "315d270060732f8f6081da96b907653f13f585f7644d1e3600781f08207d8239"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.57.0/nebcli_6.57.0_linux_arm64.tar.gz"
      sha256 "e9bbc502714dfc4fe09bab38dd4a700039ccc6b6bb4a8b30b10c3865ff7ef9a4"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.57.0/nebcli_6.57.0_linux_amd64.tar.gz"
      sha256 "2ba3bfce3730a1a4561e114eefe0e2d49912a9044a4795587eef8e52ff10a8ef"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
