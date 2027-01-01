# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "8.1.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.1.0/nebcli_8.1.0_darwin_all.tar.gz"
    sha256 "09bc5b79cff9fee7b3e2c94620b56e423f90b67df4347636579d68f806e38bab"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.1.0/nebcli_8.1.0_linux_arm64.tar.gz"
      sha256 "41dcfe84734999e4f341a15344d7f22ef9b6ecc24500894b5717565929e58ddf"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.1.0/nebcli_8.1.0_linux_amd64.tar.gz"
      sha256 "fc217cc0e1b837535f5429126a3641a1788241ebe35900d7c21ad3e01c3a3881"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
