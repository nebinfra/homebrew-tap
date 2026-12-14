# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.70.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.70.0/nebcli_6.70.0_darwin_all.tar.gz"
    sha256 "2d4a3e95046b70fea84d50f43596072f9c1ac14ddef242324c209cdbd45b9638"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.70.0/nebcli_6.70.0_linux_arm64.tar.gz"
      sha256 "97c6c843b670bc2cfc6963eebe228c9c00df8db4bc9a105fe1e8d5ee44c659e3"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.70.0/nebcli_6.70.0_linux_amd64.tar.gz"
      sha256 "3e53f3f1914a0091e5af442657d5f0b59bdca31eb5e723bb3de0024c907c6abc"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
