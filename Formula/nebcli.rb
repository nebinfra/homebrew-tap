# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.60.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.60.1/nebcli_6.60.1_darwin_all.tar.gz"
    sha256 "592ee1d6fc668f9b0bc822590f913b86b02e299c1ea40bbacd5d810323bf06d9"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.60.1/nebcli_6.60.1_linux_arm64.tar.gz"
      sha256 "ddea544fa58d31da3ad201e05d54ea1f002ab64c57d44394b43e2fa5b5107ab9"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.60.1/nebcli_6.60.1_linux_amd64.tar.gz"
      sha256 "f9eef230826dfde44b82d87c87e716cdb2153c6ef46ec2f0d70da0ec8cf0bcce"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
