class Scout < Formula
  desc "Search with Parallel or Brave, fetch pages, and explore GitHub"
  homepage "https://github.com/thkt/scout"
  version "2.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v2.10.1/scout-aarch64-apple-darwin.tar.gz"
      sha256 "82528a54f5d6811f652f4d49d586404fe0d6e9178bccfcc58b9c9b64a529a9a7"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v2.10.1/scout-x86_64-apple-darwin.tar.gz"
      sha256 "292cb8446af72b096e6131e69f58c3bb4850dcb8f4c60187036aae7d52d0f842"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v2.10.1/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5784d2f0b1b786ffe5b1ae795b2be7bb544e9a37bbb17f172613c5ffdf918a04"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v2.10.1/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "08b0cdf94be13e5075457d10075e77a0f1fe9b685144a2accfb275da124d1ce0"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
