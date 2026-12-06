class Scout < Formula
  desc "Search with Parallel or Brave, fetch pages, and explore GitHub"
  homepage "https://github.com/thkt/scout"
  version "4.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v4.0.1/scout-aarch64-apple-darwin.tar.gz"
      sha256 "1f15cc9f57ee96a7fd4a36f2cd48bf9cf91bc20f975049f7c93e694e2bd6c079"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v4.0.1/scout-x86_64-apple-darwin.tar.gz"
      sha256 "377deb1702e89d03a82e53fdbd6ca4396ec7fc2e2574b084f8fa5f247b836bc4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v4.0.1/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cf068f509b5ef1b596be779df990053cfeb019ceddc23547d46587f4c55ec178"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v4.0.1/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "939441419365b9f8b7718e8dd126b4796c1f08b488b55f73db8fad1be0e41d6f"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
