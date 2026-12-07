# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.67.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.67.0/nebcli_6.67.0_darwin_all.tar.gz"
    sha256 "fdea763311e6645a1680ac3041554af8e0be5ab2c1f48ebaad69468633e03993"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.67.0/nebcli_6.67.0_linux_arm64.tar.gz"
      sha256 "7d206ae3f250bf6b481c648d5c8b0945c862253dd22347ebec76e21a0ee91373"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.67.0/nebcli_6.67.0_linux_amd64.tar.gz"
      sha256 "249488e7debedf13e191669b49f13c123cf8ccc79253109a04ed1fede6bb0deb"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
