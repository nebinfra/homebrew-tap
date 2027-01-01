# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "8.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.2.0/nebcli_8.2.0_darwin_all.tar.gz"
    sha256 "ec281b110a9d31c155d1a7368d5bf703c49eda7d1dea51be419eefdfcd2aef8c"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.2.0/nebcli_8.2.0_linux_arm64.tar.gz"
      sha256 "8077aa88adc084ec0794aed9953c8710d9267d4d9fa1de54aeff08fb4d152234"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.2.0/nebcli_8.2.0_linux_amd64.tar.gz"
      sha256 "71469ace5f10a1413c5bd7c1703de874478937bb7f676a0ca9ac14a2bbe503d6"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
