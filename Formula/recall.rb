class Recall < Formula
  desc "Search past Claude Code and Codex sessions with semantic search"
  homepage "https://github.com/thkt/recall"
  version "0.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/recall/releases/download/v0.21.0/recall-aarch64-apple-darwin.tar.gz"
      sha256 "be4fb837dfe902e0ef8ffa9968c9b690aa47baa438af98fad4f6d97952240cb8"
    end
  end

  def install
    bin.install "recall"
  end

  test do
    assert_match "recall", shell_output("#{bin}/recall --help")
  end
end
