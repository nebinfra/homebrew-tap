# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.86.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.86.1/nebcli_6.86.1_darwin_all.tar.gz"
    sha256 "6e499f3ed12b272e80590ab567efc7756758c955af0989c03c33624968bea844"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.86.1/nebcli_6.86.1_linux_arm64.tar.gz"
      sha256 "55e751dde18ce989588831eaa5d31286f3bbb6c4b3269500ce0fa2e71b7de874"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.86.1/nebcli_6.86.1_linux_amd64.tar.gz"
      sha256 "52181ab652ff36e6e4630e7f950d9c541a0c5a20b820ba97e6988121c632dc3c"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
