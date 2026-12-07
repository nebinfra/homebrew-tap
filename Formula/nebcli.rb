# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.66.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.66.0/nebcli_6.66.0_darwin_all.tar.gz"
    sha256 "a3e2781d445c3b61c1532432b265a855b7dcf441816e7182a73dfbf55e0a53bf"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.66.0/nebcli_6.66.0_linux_arm64.tar.gz"
      sha256 "61ed4bf1cd60f68c85995ab51c94fd7a448426f5ea602f2baed388bbb0ef9c0a"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.66.0/nebcli_6.66.0_linux_amd64.tar.gz"
      sha256 "dcc88a540b5c8ccc6e8db356f47d11ab7e5014de82764fba61b80bccfbd2e98f"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
