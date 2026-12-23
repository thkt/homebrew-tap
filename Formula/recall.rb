class Recall < Formula
  desc "Search past Claude Code and Codex sessions with semantic search"
  homepage "https://github.com/thkt/recall"
  version "0.30.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/recall/releases/download/v0.30.0/recall-aarch64-apple-darwin.tar.gz"
      sha256 "dfb75869d7d064e70a279f49a2945e2850445a55c1efb058a80b0b9ad3d11d85"
    end
  end

  def install
    bin.install "recall"
  end

  test do
    assert_match "recall", shell_output("#{bin}/recall --help")
  end
end
