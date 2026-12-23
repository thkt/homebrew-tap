class Recall < Formula
  desc "Search past Claude Code and Codex sessions with semantic search"
  homepage "https://github.com/thkt/recall"
  version "0.29.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/recall/releases/download/v0.29.0/recall-aarch64-apple-darwin.tar.gz"
      sha256 "ef1e2a1b69ed049b95c43d32047768529cef95afffad8c38fb3f34216c9b9a18"
    end
  end

  def install
    bin.install "recall"
  end

  test do
    assert_match "recall", shell_output("#{bin}/recall --help")
  end
end
