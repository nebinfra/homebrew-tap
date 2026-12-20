# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.79.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.79.0/nebcli_6.79.0_darwin_all.tar.gz"
    sha256 "f93f8420c96d9f29e3302aa7646e9f8be9298d99631dfbc9aa7dc635623e9704"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.79.0/nebcli_6.79.0_linux_arm64.tar.gz"
      sha256 "925c1122650f0bcc0c234bba753fd7a9d91a03a36b283eb11de08c227e393683"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.79.0/nebcli_6.79.0_linux_amd64.tar.gz"
      sha256 "574590cdfe1a55dec63ab5be1812c8115972ae61e9e0c83789f30413443c17e8"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
