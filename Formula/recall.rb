class Recall < Formula
  desc "Search past Claude Code and Codex sessions with semantic search"
  homepage "https://github.com/thkt/recall"
  version "0.18.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/recall/releases/download/v0.18.1/recall-aarch64-apple-darwin.tar.gz"
      sha256 "1d4e84ceb775c13f2d1e89b6593e64bfed2607ef16aba58a0cb8ea1486b166fd"
    end
  end

  def install
    bin.install "recall"
  end

  test do
    assert_match "recall", shell_output("#{bin}/recall --help")
  end
end
