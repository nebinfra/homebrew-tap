# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "8.1.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.1.2/nebcli_8.1.2_darwin_all.tar.gz"
    sha256 "c7e2851f3803f792c7ad6d9aaa967e0dfce45ea8bada966556621f392cc568bf"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.1.2/nebcli_8.1.2_linux_arm64.tar.gz"
      sha256 "17e4e5b809dc74e6786a9ed54a0fda61818d8963f4dc06ff3392c542f47f98ba"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.1.2/nebcli_8.1.2_linux_amd64.tar.gz"
      sha256 "d72d4eb30bb572c7c159aa694a1d23accb324c8f35313a7661dcf2e69558d3ad"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
