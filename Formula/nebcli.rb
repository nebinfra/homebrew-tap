# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.88.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.88.0/nebcli_6.88.0_darwin_all.tar.gz"
    sha256 "a99b5d506920263d4fa4ef62d1eb396642b5b24ddcc0175c535a49a2ad11ffca"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.88.0/nebcli_6.88.0_linux_arm64.tar.gz"
      sha256 "b45773cdfb14906431ef76014fdcd47fefde25ff828ce19f3b30f88a149d5c06"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.88.0/nebcli_6.88.0_linux_amd64.tar.gz"
      sha256 "3f94aab0aa720790b6968ab11822be32be26e40b46ed813ee035eb564ad53878"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
