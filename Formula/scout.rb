class Scout < Formula
  desc "Search with Parallel or Brave, fetch pages, and explore GitHub"
  homepage "https://github.com/thkt/scout"
  version "4.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v4.0.2/scout-aarch64-apple-darwin.tar.gz"
      sha256 "a11e7579e2b59d87008731f662a2f88708e04c37efe92a97ce4c10d5f8d091f1"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v4.0.2/scout-x86_64-apple-darwin.tar.gz"
      sha256 "1d17f9a5f3f75da537ba0c4f2c21908062099f71a70262ee4bacf57ae0eccf60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v4.0.2/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f16fdb9009567639821db91a1ef6ae4de4ba631704b6fd85dc727348f1130d4"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v4.0.2/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a7c0ff00b91adfb875ccd0361efe0262a2cd72e666fd3cb9e0741e63602832f3"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
