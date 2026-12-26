# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.87.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.87.0/nebcli_6.87.0_darwin_all.tar.gz"
    sha256 "337e3f9dabeeefc4eebc66e55f1c803370ecec2dd3e23410dfb3e6ba7cb5adcc"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.87.0/nebcli_6.87.0_linux_arm64.tar.gz"
      sha256 "535edf5deeb38db1f0e73f278101bf1e2c561a1fd3b5121b0287ac94e75c28d7"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.87.0/nebcli_6.87.0_linux_amd64.tar.gz"
      sha256 "3e4df4b320acb0ec06692ad852a6ae3df0e6a2788e177834238bf0ee2f46e13a"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
