class Recall < Formula
  desc "Search past Claude Code and Codex sessions with semantic search"
  homepage "https://github.com/thkt/recall"
  version "0.23.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/recall/releases/download/v0.23.0/recall-aarch64-apple-darwin.tar.gz"
      sha256 "8c2b61a53fe894bc7459450437cf8dcd51a65c33774832f6fbcc0062a776cab6"
    end
  end

  def install
    bin.install "recall"
  end

  test do
    assert_match "recall", shell_output("#{bin}/recall --help")
  end
end
