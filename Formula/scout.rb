class Scout < Formula
  desc "CLI for Brave Search, page fetching, and GitHub exploration"
  homepage "https://github.com/thkt/scout"
  version "2.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v2.9.0/scout-aarch64-apple-darwin.tar.gz"
      sha256 "ae2a7ee8ee24371268f8e8846a81b981e03d5f63c32f8421cbe9b30bbe2d82e1"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v2.9.0/scout-x86_64-apple-darwin.tar.gz"
      sha256 "e5b913ab042c178317f70513e2a93dc39f5cff47337b668bff876a2b6893b365"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v2.9.0/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c9a577a7f14a3eddfe618e468303dc7beb3b3723f91fea125e2a5cce04bbb8b6"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v2.9.0/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ff389314c69f224bca8911f1f14966600164416c01eb9812910ce51c3455977"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
