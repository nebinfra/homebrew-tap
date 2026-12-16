# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.71.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.71.2/nebcli_6.71.2_darwin_all.tar.gz"
    sha256 "7b163899e8d053698a6885afebf9c0d868a16e079e8a7db6786b1b92b03aa51a"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.71.2/nebcli_6.71.2_linux_arm64.tar.gz"
      sha256 "84b5a211ddb8b0a063125705b7c1e91b7094e65fde88927a5eb85c1e82cb36a0"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.71.2/nebcli_6.71.2_linux_amd64.tar.gz"
      sha256 "3fee268c85b4bc26bb45e228fcbf4f31967373736458a3dad4aa36931f885af4"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
