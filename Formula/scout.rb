class Scout < Formula
  desc "Search with Parallel and fetch pages as Markdown"
  homepage "https://github.com/thkt/scout"
  version "6.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.1.0/scout-aarch64-apple-darwin.tar.gz"
      sha256 "bb9923442c3bcd128ed1000eb9912063b77958234165b763b25f345d1882822b"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.1.0/scout-x86_64-apple-darwin.tar.gz"
      sha256 "b6ac2029b5a91f05efe4e00dea8ec215ab502d2056b8cd4b47e454e50c0179d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.1.0/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "82caddf178fc9f3c007837993aa68d4afb94a4ada7a1257dfe755a039e25c9bb"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.1.0/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "18c07bdb3a58a7eaa4a712d6881347f6e3f4fce8112a56eada98d9831f29884c"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
