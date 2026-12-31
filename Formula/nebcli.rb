# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "8.0.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.0.0/nebcli_8.0.0_darwin_all.tar.gz"
    sha256 "32850f7f0fe352a04f4bd894cdf14805a0afcbf325d00546baa6d1c65093df27"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.0.0/nebcli_8.0.0_linux_arm64.tar.gz"
      sha256 "99fe74da97810e350d63446a1fc79778494d8a84a5e16b553ee297b976d484dd"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.0.0/nebcli_8.0.0_linux_amd64.tar.gz"
      sha256 "ded8276c07379276867657b7e1c3c5d0d98da374f69dbf20d129cd4b46f2e97f"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
