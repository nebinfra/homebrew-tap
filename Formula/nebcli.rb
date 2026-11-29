# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.54.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.54.2/nebcli_6.54.2_darwin_all.tar.gz"
    sha256 "a1f80d7b8bf114de38057cc6d53a26313b0cdd76becd24eb65f9672896ffd71c"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.54.2/nebcli_6.54.2_linux_arm64.tar.gz"
      sha256 "a0206bd40972ac3005ce17279549c4870a2584095c46411385b5b8fa0a6a95ae"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.54.2/nebcli_6.54.2_linux_amd64.tar.gz"
      sha256 "4a5ded37628c62f1d9a3593e93bb2598efea54a362f10e2ba04101a55f44bd80"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
