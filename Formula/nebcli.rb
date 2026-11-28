# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.53.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.53.1/nebcli_6.53.1_darwin_all.tar.gz"
    sha256 "995248e06d8345082af9b8b138277656e56b9687fa47f4f49636268a870df0a6"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.53.1/nebcli_6.53.1_linux_arm64.tar.gz"
      sha256 "a0afeeb78ff517673dbca0b39840e4af9d64b47491c3495a2701e3d8aea475eb"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.53.1/nebcli_6.53.1_linux_amd64.tar.gz"
      sha256 "0a13f950eec8c1d76f24b9cbb3d0f60c90537114e5aaef7e64823eaedc51bccb"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
