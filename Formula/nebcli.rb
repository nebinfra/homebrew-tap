# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.78.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.78.1/nebcli_6.78.1_darwin_all.tar.gz"
    sha256 "a17ce6931ec36a95586f4ff07a636d36b9ca200867f2f6220be705ed66c3806f"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.78.1/nebcli_6.78.1_linux_arm64.tar.gz"
      sha256 "5e075050348355a89225b27e8380aaf7c6b5f1f2af02eda72c073f4a4dcee88c"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.78.1/nebcli_6.78.1_linux_amd64.tar.gz"
      sha256 "305c5c71fa61d7f4454d58256104f2bbe4a5a6dcc7238a4892a9bd28bb90e161"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
