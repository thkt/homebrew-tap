class Scout < Formula
  desc "Search with Parallel and fetch pages as Markdown"
  homepage "https://github.com/thkt/scout"
  version "6.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.1.2/scout-aarch64-apple-darwin.tar.gz"
      sha256 "2c486232af6be57b31d175699b83201bc11a13f1212afdf8897aed8fc70c1e33"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.1.2/scout-x86_64-apple-darwin.tar.gz"
      sha256 "ef7ed472bbd6a9d4cb26bf525e2f32835878af0412d2d0a967cb59eb01ca346e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.1.2/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3676d671ce363e8f81a5fc4900114b76aaacc70fe7f74bdae105fb1f99a68df2"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.1.2/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03b40f027f87d15f2786bc65316a1c06a3e55fddc7aae419ab4ec31dcafabe19"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
