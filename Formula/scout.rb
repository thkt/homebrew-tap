class Scout < Formula
  desc "Search with Parallel or Brave, fetch pages, and explore GitHub"
  homepage "https://github.com/thkt/scout"
  version "3.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v3.0.1/scout-aarch64-apple-darwin.tar.gz"
      sha256 "5baa47ba82dc8c5d5c6c57e385b8985dc619e39fada568fa1bf0284b5c325614"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v3.0.1/scout-x86_64-apple-darwin.tar.gz"
      sha256 "f8319fea6eb6d2a703a8b7438e37ab8e4c077c9604f19e80632a7ec0295cfab2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v3.0.1/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "de6d07eb52ff9939a609baa1d7a0f1d81fb6e02ce865260707c3903d6f43f770"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v3.0.1/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1f4a731ea5ae24d17e7054b59a4b515c0c6217e8e508f0086a2bc0cbcae91795"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
