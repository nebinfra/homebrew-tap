# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.53.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.53.0/nebcli_6.53.0_darwin_all.tar.gz"
    sha256 "57b85486e6aa06a3373621110c6dd96e1e18d50f7a5b588d85bdd6fcb32ffd52"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.53.0/nebcli_6.53.0_linux_arm64.tar.gz"
      sha256 "99c7610f35abd52e4b8b36a7cdc4768cbfbc556897f3a5c2c7234b7f81bc7bce"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.53.0/nebcli_6.53.0_linux_amd64.tar.gz"
      sha256 "9f8639c84298ad7d3f2604452ee912c7edcb383c530f763cc743f3710288c64c"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
