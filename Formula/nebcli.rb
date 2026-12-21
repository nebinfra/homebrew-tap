# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.80.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.80.1/nebcli_6.80.1_darwin_all.tar.gz"
    sha256 "87784402584ba408e8ee0e7ebfeb54164d7d6ddbae623512015e49f28d2650eb"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.80.1/nebcli_6.80.1_linux_arm64.tar.gz"
      sha256 "deb0fd661f9971fd62c51c1b0e706786ea851151621d0941ff3118804811c86a"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.80.1/nebcli_6.80.1_linux_amd64.tar.gz"
      sha256 "4b66e131c71f996f8e204acff1bd45699a388107da801fff7cb067b4f5cda07f"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
