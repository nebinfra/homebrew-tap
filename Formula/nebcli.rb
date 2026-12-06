# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.64.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.64.2/nebcli_6.64.2_darwin_all.tar.gz"
    sha256 "b665bdbb0b459ecf101984926e5f0d228f852dfe709a647644bd5c23f1ddce1a"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.64.2/nebcli_6.64.2_linux_arm64.tar.gz"
      sha256 "3b7d8ae727e8541704b3e5e48bfa117367f1c0a3954f8bce1044d0bc2e6a7d2a"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.64.2/nebcli_6.64.2_linux_amd64.tar.gz"
      sha256 "861128206c51331597871f188b84559b7fa0d0db3164af6517c97e89d797ebea"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
