# typed: false
# frozen_string_literal: true

class Nebcli < Formula
  desc "nebcli command-line tool"
  homepage "https://github.com/nebinfra/nebcli-dist"
  version "8.0.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.0.2/nebcli_8.0.2_darwin_all.tar.gz"
    sha256 "1e0fb9b95ad67207753b6c74297be58abadaf00c37186f46918f294f3e153962"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.0.2/nebcli_8.0.2_linux_arm64.tar.gz"
      sha256 "108a90beb82e58e5ed35b0eb3b1799e3e9026cde2469c6210fb1153dfaec7e73"
    else
      url "https://github.com/nebinfra/nebcli-dist/releases/download/v8.0.2/nebcli_8.0.2_linux_amd64.tar.gz"
      sha256 "9194ecbae947bf68c20bb3c55e37926623d87258c1d3ee2252c048725ee6fa07"
    end
  end

  def install
    bin.install "nebcli"
  end

  test do
    system "#{bin}/nebcli", "version"
  end
end
