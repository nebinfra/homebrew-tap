# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.84.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.84.0/nebcli_6.84.0_darwin_all.tar.gz"
    sha256 "360a0f90f1092ca3a524acbfa351613ab53a448716926ee564b2a334c2ed242d"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.84.0/nebcli_6.84.0_linux_arm64.tar.gz"
      sha256 "fa5609f269560e49c04b3e922f4e00a8fdf8c27b075eabebdda25dbc0aca94d0"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.84.0/nebcli_6.84.0_linux_amd64.tar.gz"
      sha256 "0140a18ef386a26f4c1bb7d2d3ac9cd1705d461c6223602175d46b13019ceaa8"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
