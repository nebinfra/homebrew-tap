# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.72.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.72.0/nebcli_6.72.0_darwin_all.tar.gz"
    sha256 "5b2131775be491926db421678e735a00abd906fb18b5069fed0c353cd44a4a34"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.72.0/nebcli_6.72.0_linux_arm64.tar.gz"
      sha256 "1fbe07421ca7dbb8f1426eccfbc78cc8ed077cf592707425d1dea59ceab4ef76"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.72.0/nebcli_6.72.0_linux_amd64.tar.gz"
      sha256 "f201b554996f0d7a1fb3f4b4ea8e524753eea943ae793803081a3ddd78a6876e"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
