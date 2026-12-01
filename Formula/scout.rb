class Scout < Formula
  desc "Search with Parallel or Brave, fetch pages, and explore GitHub"
  homepage "https://github.com/thkt/scout"
  version "2.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v2.10.0/scout-aarch64-apple-darwin.tar.gz"
      sha256 "7b57ae9e8320466900c8c874c460d1023dc91e9f68411c768cab0e732381fba9"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v2.10.0/scout-x86_64-apple-darwin.tar.gz"
      sha256 "0d6a5a948db2c97762fc48976f2ef5504a246b0ab2cedefc9e6a89b413a9b26e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v2.10.0/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a9c1bfdbd09cb149a6c7b573ce0cfe8bd73db88181146538c4f92ffdc3d106b2"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v2.10.0/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e0099e5fc967964c1ffbd9ae6cde28958b2615f532c4975628100ae77ae2295"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
