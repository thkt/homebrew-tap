class Recall < Formula
  desc "Search past Claude Code and Codex sessions with semantic search"
  homepage "https://github.com/thkt/recall"
  version "0.28.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/recall/releases/download/v0.28.0/recall-aarch64-apple-darwin.tar.gz"
      sha256 "843d01dbbc49b16a1fabff7856fb65d5cbfd0dcdc82841f0a15f0456de902bf8"
    end
  end

  def install
    bin.install "recall"
  end

  test do
    assert_match "recall", shell_output("#{bin}/recall --help")
  end
end
