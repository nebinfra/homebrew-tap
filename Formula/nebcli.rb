# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.64.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.64.1/nebcli_6.64.1_darwin_all.tar.gz"
    sha256 "acca082f17b3e64970f4630bb6bedd104afdf78f2c3ae6e342d2ba7ba0807032"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.64.1/nebcli_6.64.1_linux_arm64.tar.gz"
      sha256 "12beba6abfff339d8e54e495c965643661613dce261ee8ae71e4b76fd8956b4e"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.64.1/nebcli_6.64.1_linux_amd64.tar.gz"
      sha256 "76fdfc3ebaf624be7baf319dd404a07eb627d1e58364432624a74f96c096e261"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
