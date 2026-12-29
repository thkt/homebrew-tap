class Scout < Formula
  desc "Search with Parallel and fetch pages as Markdown"
  homepage "https://github.com/thkt/scout"
  version "6.1.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.1.6/scout-aarch64-apple-darwin.tar.gz"
      sha256 "ebff7a13d800af5528d9a64143d77cc1a56a3640e853e8150e3dfa4c745ed93f"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.1.6/scout-x86_64-apple-darwin.tar.gz"
      sha256 "d435f6700e25c6cc6a841bf2274331306e827bf18958e3730f7144baf4e1d141"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.1.6/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b3dfcbe94b458e830b62cc8e37d59ea48c0956ad5b2c030ab4f5cf05744db023"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.1.6/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c25c62e6a5601da1747adbd32fe2c1418299394b5642d5df8b239fcbe46d2aa2"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
