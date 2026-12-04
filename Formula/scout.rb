class Scout < Formula
  desc "Search with Parallel or Brave, fetch pages, and explore GitHub"
  homepage "https://github.com/thkt/scout"
  version "3.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v3.0.4/scout-aarch64-apple-darwin.tar.gz"
      sha256 "47196a04a44ada77d2f609d966099e9e439956dc7ef54dc93769d3af16b44608"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v3.0.4/scout-x86_64-apple-darwin.tar.gz"
      sha256 "10e165b954cff8d0b97948c1bccc4ceddfd6f99ff0ec254f61025d16845a96bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v3.0.4/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "075e527c8c7494f8500cba53382046596b55e9b29651194fe9184f5e04623cce"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v3.0.4/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d13030ffde4c1f318ed9e4cceab1a862fafb462c81819b8ddbef824a829c55f"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
