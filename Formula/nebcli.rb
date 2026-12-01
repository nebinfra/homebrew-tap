# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "6.59.3"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.59.3/nebcli_6.59.3_darwin_all.tar.gz"
    sha256 "fbf94ab962f713f13aa55dfe7df6c970d06d653d99c37b3c756684eb0cfe996a"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.59.3/nebcli_6.59.3_linux_arm64.tar.gz"
      sha256 "d538624967ad99b4aed567120c3ecdbae7a4326c0f6c980289084b30ff79512b"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v6.59.3/nebcli_6.59.3_linux_amd64.tar.gz"
      sha256 "b2b6f72ed41bb56b26c6732b662028ddccd0abe626960cad7f7aa712bd969432"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
