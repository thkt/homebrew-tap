class Scout < Formula
  desc "Search with Parallel and fetch pages as Markdown"
  homepage "https://github.com/thkt/scout"
  version "6.1.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.1.7/scout-aarch64-apple-darwin.tar.gz"
      sha256 "e73ca8bbebad83ae5ac40c7b3f8301ade7f7a1848a44e88c991f65f00a7fb367"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.1.7/scout-x86_64-apple-darwin.tar.gz"
      sha256 "7c118223b6ad8b31dcffa9b3ca003ae3a7d0ceaaf63d592ae76807b9b05fcf58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.1.7/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a53f228598bf3f87e55381df4169f94f66a5a6c15f549200aa9684633f5d15a5"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.1.7/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c5bc70e2bb20e168cb978babf7f988ffc7b09d7d5228788232aec7f181997532"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
