# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.59.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.59.0/nebcli_6.59.0_darwin_all.tar.gz"
    sha256 "a0ddd3b43d639bc15113c99cead80f8e4b0b4a8683f7181ecdfe627c20935c43"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.59.0/nebcli_6.59.0_linux_arm64.tar.gz"
      sha256 "0ab2036efbc28cbc90f9c6381596346d7b63b1698df8a1d7f4ba7a197af12fd9"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.59.0/nebcli_6.59.0_linux_amd64.tar.gz"
      sha256 "5cf3e9167001c6ea9e49ac3a2df5340af365d49c10e7c34f8036a011f6c790f7"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
