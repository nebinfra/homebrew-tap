# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.77.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.77.0/nebcli_6.77.0_darwin_all.tar.gz"
    sha256 "45a9a78e227a9aabb24a3ee9b8b76823b04901b59bf141582257aecb254bd66e"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.77.0/nebcli_6.77.0_linux_arm64.tar.gz"
      sha256 "56c43165768c6ad39f9c0a7aeef3a3b3857b24f0f10ef1bbc701488f412a0d1f"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.77.0/nebcli_6.77.0_linux_amd64.tar.gz"
      sha256 "8f5fbe6cf8723a5dd055004876c47d4cfeafc8211ac008dd82dd0bcbecd5264e"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
