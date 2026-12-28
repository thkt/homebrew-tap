class Scout < Formula
  desc "Search with Parallel and fetch pages as Markdown"
  homepage "https://github.com/thkt/scout"
  version "6.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.1.4/scout-aarch64-apple-darwin.tar.gz"
      sha256 "bfd393db5b53e33200e87c0a29a578f458041aa1e402043e1087dc9344dc4d23"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.1.4/scout-x86_64-apple-darwin.tar.gz"
      sha256 "452330bd73c4ce3287511712bd8ad21273dba861ad954064f1c6e46ae0f0e4e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.1.4/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e3faf7fad2b52539ee40b0df3c3d61179d9958b667ec9a6c8cd9561ebb35ffbc"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.1.4/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cfe6adb7ac07a11ed2a7f62e103e5defdf428d5bb1785aac85676603a9135b9f"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
