class Recall < Formula
  desc "Search past Claude Code and Codex sessions with semantic search"
  homepage "https://github.com/thkt/recall"
  version "0.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/recall/releases/download/v0.19.0/recall-aarch64-apple-darwin.tar.gz"
      sha256 "c50a85a9eced2ca38cc98d40b2cdfd69991bb474852de72fa5bbedcceaab09a7"
    end
  end

  def install
    bin.install "recall"
  end

  test do
    assert_match "recall", shell_output("#{bin}/recall --help")
  end
end
