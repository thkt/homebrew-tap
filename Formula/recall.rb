class Recall < Formula
  desc "Search past Claude Code and Codex sessions with semantic search"
  homepage "https://github.com/thkt/recall"
  version "0.26.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/recall/releases/download/v0.26.0/recall-aarch64-apple-darwin.tar.gz"
      sha256 "b41937a04ada123b64c280feaa195829a40c2fb6ed7c9970dfce28bcd2ea142d"
    end
  end

  def install
    bin.install "recall"
  end

  test do
    assert_match "recall", shell_output("#{bin}/recall --help")
  end
end
