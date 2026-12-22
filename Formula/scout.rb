class Scout < Formula
  desc "Search with Parallel and fetch pages as Markdown"
  homepage "https://github.com/thkt/scout"
  version "6.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.0.0/scout-aarch64-apple-darwin.tar.gz"
      sha256 "5b07bf758f0bf34ebcb93c649590aa96c0c571757287a9b85aac3aa0f77ac1d2"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.0.0/scout-x86_64-apple-darwin.tar.gz"
      sha256 "33f2bb66e28376c749e5ffeed18d3cd27eb9b91391c60e260ab224e5b8b642ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.0.0/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8fc1275468ed50eb39ec84621825a1c1ed630d7181defafb855058ae6e50ace0"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.0.0/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "179ef75f67f34e04cbd3b94a3af0b3b865852ee007b9dddaff82df1f46f777e0"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
