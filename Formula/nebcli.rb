# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.61.4"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.61.4/nebcli_6.61.4_darwin_all.tar.gz"
    sha256 "b76c48c6b4376bda885128f8ad46acf791fa68618c813be3f11a4f10e8630b43"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.61.4/nebcli_6.61.4_linux_arm64.tar.gz"
      sha256 "3781a03a47d02e22e837fa21efcdf66799fa827f6144222ab5f4e11da828ec01"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.61.4/nebcli_6.61.4_linux_amd64.tar.gz"
      sha256 "95420fb3820fc66d5314ee5e06d5b2013b0795138fd7a620fb83da4b59f95c22"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
