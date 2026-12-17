class Recall < Formula
  desc "Search past Claude Code and Codex sessions with semantic search"
  homepage "https://github.com/thkt/recall"
  version "0.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/recall/releases/download/v0.24.0/recall-aarch64-apple-darwin.tar.gz"
      sha256 "45d9fc43f9962e3508200012c53dfc01908191cb69bcd10312d4236bb89f59c8"
    end
  end

  def install
    bin.install "recall"
  end

  test do
    assert_match "recall", shell_output("#{bin}/recall --help")
  end
end
