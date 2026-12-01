# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.60.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.60.0/nebcli_6.60.0_darwin_all.tar.gz"
    sha256 "5aa246439f64674cae0fdc858a246a7231d53ad7bddf0d25b4a4f8bc600f03db"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.60.0/nebcli_6.60.0_linux_arm64.tar.gz"
      sha256 "f4e61e398fae77870bae9bd47c9757c37b95f2578360f7e9ef662f62f6925b9a"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.60.0/nebcli_6.60.0_linux_amd64.tar.gz"
      sha256 "407fcef32e0f8af999fd12248729c8970bb4ec670a767d7e14aaddefe99ff862"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
