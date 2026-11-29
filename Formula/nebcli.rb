# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.55.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.55.0/nebcli_6.55.0_darwin_all.tar.gz"
    sha256 "563bc4714e1a5914d35e91661127aef13811c5622e8c9dd215959840f18f0aad"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.55.0/nebcli_6.55.0_linux_arm64.tar.gz"
      sha256 "d63187bde63fad66c6197751214af6018c163e280ed3f7852a92b6e5ac60b2f5"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.55.0/nebcli_6.55.0_linux_amd64.tar.gz"
      sha256 "26ff03cc8229edc78ddb4a9b95525d44bb9241999abae230c79ad2862b51f289"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
