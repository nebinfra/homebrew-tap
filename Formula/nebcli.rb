# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.55.3"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.55.3/nebcli_6.55.3_darwin_all.tar.gz"
    sha256 "3b7a7e4cbbfba5a9871e58be40f97aeef1ad2a8129d2aeae95f713447c04c585"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.55.3/nebcli_6.55.3_linux_arm64.tar.gz"
      sha256 "a2c7cfc65a4110fc792cea5c6322723660c52b80a7167186d3424e3b90291a28"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.55.3/nebcli_6.55.3_linux_amd64.tar.gz"
      sha256 "5e0972606dd8e648e244197521140af24e4fb1cbdfc1e8a1f01e1392b91557be"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
