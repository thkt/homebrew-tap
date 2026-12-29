class Scout < Formula
  desc "Search with Parallel and fetch pages as Markdown"
  homepage "https://github.com/thkt/scout"
  version "6.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.1.5/scout-aarch64-apple-darwin.tar.gz"
      sha256 "8600feb64a266c2cb2b4ab97ba0ebd0240d16e7e01c1282c4bf47bcb1cbf39a7"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.1.5/scout-x86_64-apple-darwin.tar.gz"
      sha256 "8df3f6e6fbbdbd58cb328d5d53450e0043943a2e5e94b6b079fddda931b7a593"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.1.5/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9e768390e06ea8ac6a490f3d59388151d661ea86bf1c05861f36a6e4775d8909"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.1.5/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "566c94b98fa433e92c34c2c519f5e74c0c16d5218f9cf3b98d53c0c0f7374ff1"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
