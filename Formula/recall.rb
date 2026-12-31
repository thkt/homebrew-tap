class Recall < Formula
  desc "Search past Claude Code and Codex sessions with semantic search"
  homepage "https://github.com/thkt/recall"
  version "0.32.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/recall/releases/download/v0.32.0/recall-aarch64-apple-darwin.tar.gz"
      sha256 "6a5caf3ea3765158fa3b6e275e685e9e9cf98cfd35674800071824ef25ea7ea6"
    end
  end

  def install
    bin.install "recall"
  end

  test do
    assert_match "recall", shell_output("#{bin}/recall --help")
  end
end
