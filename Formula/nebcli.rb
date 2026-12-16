# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.71.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.71.1/nebcli_6.71.1_darwin_all.tar.gz"
    sha256 "bbfbb8cfd6313a4e7cce76de1dd55177eb6bbdfcfd5f1c61d986645ce96ac694"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.71.1/nebcli_6.71.1_linux_arm64.tar.gz"
      sha256 "75c1d1a3725902ae8009a606188aab2be6c982e664bb97932deb824959614df9"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.71.1/nebcli_6.71.1_linux_amd64.tar.gz"
      sha256 "76df0924e09cfdc00bf7cd6a11bdabb4d4942e696a87380e4cfb265a7599b01f"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
