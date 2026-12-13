# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.69.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.69.1/nebcli_6.69.1_darwin_all.tar.gz"
    sha256 "2c28e9fae0193504c29941de19a965d9a840e86d85d17a33d4e5679b8f8e37e7"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.69.1/nebcli_6.69.1_linux_arm64.tar.gz"
      sha256 "f9ec78ab0a8ecf1978bbf024a22d102994adbb186ccfcaa17c356f9767515c44"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.69.1/nebcli_6.69.1_linux_amd64.tar.gz"
      sha256 "38b978effb5174d979e23c2ee853de1c73831a0d968ceb2e66211ba6a1590601"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
