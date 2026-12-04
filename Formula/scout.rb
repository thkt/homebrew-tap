class Scout < Formula
  desc "Search with Parallel or Brave, fetch pages, and explore GitHub"
  homepage "https://github.com/thkt/scout"
  version "2.10.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v2.10.3/scout-aarch64-apple-darwin.tar.gz"
      sha256 "668c90c899d6b329ed46972a09fa1d343d1c38a4746ac2d91edc06071c5eaae6"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v2.10.3/scout-x86_64-apple-darwin.tar.gz"
      sha256 "9ff5ec806426f69931e15f4f6b297e9a941a00e7b839dcd7937cb2c9012c1041"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v2.10.3/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f8ed6d7f77265cd30ec2d89e29b474aab1e5b054cd5b5185d63dd8e8aa0215c"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v2.10.3/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "79aba9622442901452073d9b3ce893d024bd360fe9fb3c217de96d13e42f7914"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
