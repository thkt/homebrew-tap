class Recall < Formula
  desc "Search past Claude Code and Codex sessions with semantic search"
  homepage "https://github.com/thkt/recall"
  version "0.31.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/recall/releases/download/v0.31.1/recall-aarch64-apple-darwin.tar.gz"
      sha256 "fd72f8cf247d37e06158120bb79bdcdb5bef05e9c9ab52a86e748ec28668c440"
    end
  end

  def install
    bin.install "recall"
  end

  test do
    assert_match "recall", shell_output("#{bin}/recall --help")
  end
end
