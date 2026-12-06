class Recall < Formula
  desc "Search past Claude Code and Codex sessions with semantic search"
  homepage "https://github.com/thkt/recall"
  version "0.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/recall/releases/download/v0.20.0/recall-aarch64-apple-darwin.tar.gz"
      sha256 "e9a1f68c68632372c5bd37a3f2777867b1438d8b133284ef0f0c4fb0ad6c66c0"
    end
  end

  def install
    bin.install "recall"
  end

  test do
    assert_match "recall", shell_output("#{bin}/recall --help")
  end
end
