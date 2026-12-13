class Scout < Formula
  desc "Search with Parallel or Brave, fetch pages, and explore GitHub"
  homepage "https://github.com/thkt/scout"
  version "5.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v5.1.0/scout-aarch64-apple-darwin.tar.gz"
      sha256 "53732f7ccc920bf4673a6f9514eee84a9e5507da21011daabf55200944e738ec"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v5.1.0/scout-x86_64-apple-darwin.tar.gz"
      sha256 "24abd80bda449ca038349a9b359cfa7b523331ca2d8c8eddfd6195a76fdcf49a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v5.1.0/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f5974e893197b323c2ceb437db9cbe0283927797453707b5a6d7591c01fcb77e"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v5.1.0/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d90ac6dacd0a46cfcb5618006c1a241c7cc037877058864f4272d6a022f5cc0"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
