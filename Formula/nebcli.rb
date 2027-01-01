# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "8.1.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.1.1/nebcli_8.1.1_darwin_all.tar.gz"
    sha256 "ef73e80b48499ce2cbbcf25e934da2f1ae70cf17f73d94846a0c1780a4fa7ba4"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.1.1/nebcli_8.1.1_linux_arm64.tar.gz"
      sha256 "5b497897bb397deba19fd786be8df06d7b73a9257d035a3042291a9503c44c35"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.1.1/nebcli_8.1.1_linux_amd64.tar.gz"
      sha256 "ce2852a26aef724cac6810fcb3d882af31702369f930c428fada2a850ebb903b"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
