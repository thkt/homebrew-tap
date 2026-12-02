class Scout < Formula
  desc "Search with Parallel or Brave, fetch pages, and explore GitHub"
  homepage "https://github.com/thkt/scout"
  version "2.10.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v2.10.2/scout-aarch64-apple-darwin.tar.gz"
      sha256 "2ea5a11d2aef57722ac386408588be5cc9a86b8e31f1d2987534539fd2570b78"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v2.10.2/scout-x86_64-apple-darwin.tar.gz"
      sha256 "317ae625bf924f901d2e13293a97e8bb7e299d808861d3feba3fb1323b4f1694"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v2.10.2/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "02aefc3e446139f5938ce57d012c4c55e948e3bd11e6dee21422923c0013201c"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v2.10.2/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "79c7794d6fde79b2ecf8fcc06cb4ee682e6c4d7c662bc732a398d7552755a3e1"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
