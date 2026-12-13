class Scout < Formula
  desc "Search with Parallel or Brave, fetch pages, and explore GitHub"
  homepage "https://github.com/thkt/scout"
  version "5.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v5.0.0/scout-aarch64-apple-darwin.tar.gz"
      sha256 "e5a5d78bd88fd2e6ceb83c3a5d8252d872f8e19bbe0bc407baccef03c3948467"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v5.0.0/scout-x86_64-apple-darwin.tar.gz"
      sha256 "9993edab91397c05bbd827c655ffdf4637b4ac1af9f3c5aceaa4475fb97b8aaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v5.0.0/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c529fb29415e11d2bf404b44c8f446f1e372bce5f45a899524ca6896410bc4d7"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v5.0.0/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b0839b03cc533fa98077e8eebbf2fc9662f10540f91c7633b20b59ae573b495b"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
