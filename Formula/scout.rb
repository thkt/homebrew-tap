class Scout < Formula
  desc "Search with Parallel or Brave and fetch pages as Markdown"
  homepage "https://github.com/thkt/scout"
  version "5.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v5.1.1/scout-aarch64-apple-darwin.tar.gz"
      sha256 "f8a8e1e631c9ff86995208b35aef9c58d8412c0ee618b72893e6fe6c80022619"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v5.1.1/scout-x86_64-apple-darwin.tar.gz"
      sha256 "16c2dd7026c1899487bcb79734946b7ea68b8b938140b310de11f7380080bf9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v5.1.1/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0e03044fd5daf5a43d041a43103db1c81cc78568539b7bf8f76dd022c2f92c36"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v5.1.1/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd717e0e93ef08ae2125987b28aa5a3147cc2e8865788a031888c8bbf739896a"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
