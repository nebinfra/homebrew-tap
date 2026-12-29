# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.90.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.90.0/nebcli_6.90.0_darwin_all.tar.gz"
    sha256 "5792d687a12ed6d4099f8092c468783b319fa78c003ad42de2ebde2473b1f5af"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.90.0/nebcli_6.90.0_linux_arm64.tar.gz"
      sha256 "5444992cbd9fb572954e316d71ec52c8d941529e233772e239950814b2029366"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.90.0/nebcli_6.90.0_linux_amd64.tar.gz"
      sha256 "005ab993e8a7270f61173aefcd8059199606e81bb00dba987bb2932a107ac465"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
