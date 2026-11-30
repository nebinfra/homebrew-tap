# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.56.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.56.2/nebcli_6.56.2_darwin_all.tar.gz"
    sha256 "71f9411aa67286e09521728817d7d91de93a5986ca44e4b63cf621f01e418717"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.56.2/nebcli_6.56.2_linux_arm64.tar.gz"
      sha256 "a063ea228f51fc91525fec5567b6b7949e28768d3c672ab6ab0e079b5459b5d5"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.56.2/nebcli_6.56.2_linux_amd64.tar.gz"
      sha256 "e214e97cfea25053364e94e5f305426c90b1063e88c13b12ad877ec87d227057"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
