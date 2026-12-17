# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.75.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.75.1/nebcli_6.75.1_darwin_all.tar.gz"
    sha256 "e65c952f09235ac6937bef2c80656e28329e159ffc5c997f1ba247138bc1c615"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.75.1/nebcli_6.75.1_linux_arm64.tar.gz"
      sha256 "6b84b8819b8d3864e4a53362e9a24413f5f6dbeefc5e0d48d0993751a1628c71"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.75.1/nebcli_6.75.1_linux_amd64.tar.gz"
      sha256 "2afcf20939294fe6c506b8b07afee6aa91beaf49a55ebc645c0b6111ea1c95f4"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
