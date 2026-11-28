class Recall < Formula
  desc "Search past Claude Code and Codex sessions with semantic search"
  homepage "https://github.com/thkt/recall"
  version "0.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/recall/releases/download/v0.18.0/recall-aarch64-apple-darwin.tar.gz"
      sha256 "2d4430142793f2e5d6501a84fcdac5de938e6f176a6b2a2137cef555185d77d2"
    end
  end

  def install
    bin.install "recall"
  end

  test do
    assert_match "recall", shell_output("#{bin}/recall --help")
  end
end
