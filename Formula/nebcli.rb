# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.81.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.81.0/nebcli_6.81.0_darwin_all.tar.gz"
    sha256 "71fc760842dcc1934ab05057aae06df028e847f1e48b4522e4ca156b9a4938f1"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.81.0/nebcli_6.81.0_linux_arm64.tar.gz"
      sha256 "bd911282be2bd588ac4c950f11d855cf8a150669fc1c3918fdcaccae84c6532e"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.81.0/nebcli_6.81.0_linux_amd64.tar.gz"
      sha256 "1241dcf9752739124b258057c00daba7f25ba099e8fada0a3d27cc2ff26bb254"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
