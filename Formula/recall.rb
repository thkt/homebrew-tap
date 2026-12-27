class Recall < Formula
  desc "Search past Claude Code and Codex sessions with semantic search"
  homepage "https://github.com/thkt/recall"
  version "0.31.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/recall/releases/download/v0.31.2/recall-aarch64-apple-darwin.tar.gz"
      sha256 "2572e4b5afebe1550a4b65b7975223d9aa5491ae80cb7a42cdc4681ebc8a91f0"
    end
  end

  def install
    bin.install "recall"
  end

  test do
    assert_match "recall", shell_output("#{bin}/recall --help")
  end
end
