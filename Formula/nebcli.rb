# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.91.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.91.0/nebcli_6.91.0_darwin_all.tar.gz"
    sha256 "f64fba730748fc75b7217bb2ba551d157591d3575bd3d5a4233059c7d9fcd81d"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.91.0/nebcli_6.91.0_linux_arm64.tar.gz"
      sha256 "eb298fbcac7a463bb95112ace2346e2038bd3af5955727987c58f3e733204bcf"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.91.0/nebcli_6.91.0_linux_amd64.tar.gz"
      sha256 "a8ac8f98103f4255c24275c61075d461b534dea7dd44a2449d4015aa6a8bb736"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
