# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.57.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.57.1/nebcli_6.57.1_darwin_all.tar.gz"
    sha256 "77f5afdcf10f665c7c15d8f775d596261e0ba1a88768d8883f47cd5efafb9233"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.57.1/nebcli_6.57.1_linux_arm64.tar.gz"
      sha256 "b01e606c7961e820b5fa2882a0ae11492e3795781b94760621ccd70321a58417"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.57.1/nebcli_6.57.1_linux_amd64.tar.gz"
      sha256 "87d4c253bf38a03410478cf83d2f4ca66e944a1b9bf4b25ea6b61c37a67725b6"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
