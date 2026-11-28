class Recall < Formula
  desc "Search past Claude Code and Codex sessions with semantic search"
  homepage "https://github.com/thkt/recall"
  version "0.17.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/recall/releases/download/v0.17.2/recall-aarch64-apple-darwin.tar.gz"
      sha256 "1f17d7b0b118fc6bc77dde652fe3b9c72eb5826868d0b815e0dce767330c6525"
    end
  end

  def install
    bin.install "recall"
  end

  test do
    assert_match "recall", shell_output("#{bin}/recall --help")
  end
end
