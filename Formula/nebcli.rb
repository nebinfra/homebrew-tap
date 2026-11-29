# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.53.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.53.2/nebcli_6.53.2_darwin_all.tar.gz"
    sha256 "bd81648affb2308a3afbd658406a810ac047f57b2796c95667e8e5a56169db8c"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.53.2/nebcli_6.53.2_linux_arm64.tar.gz"
      sha256 "97508c6a80f950b8bcef364f4ca4c09c20157c0afdd6a275334a97a4da01b239"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.53.2/nebcli_6.53.2_linux_amd64.tar.gz"
      sha256 "04709859474289422a46c8379cae6eab4186b92b8823777b790f16d2b086e71b"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
