class Scout < Formula
  desc "Search with Parallel or Brave, fetch pages, and explore GitHub"
  homepage "https://github.com/thkt/scout"
  version "4.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v4.0.0/scout-aarch64-apple-darwin.tar.gz"
      sha256 "22c2cdc30a5f4b948146c4195ee744d828a5b993cc70bda665b4c35e97c0e22c"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v4.0.0/scout-x86_64-apple-darwin.tar.gz"
      sha256 "56986e2b85ba38bcba2cf6c1988da2087ecf71eb2ce436479cb81e44dc6e3bcc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v4.0.0/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "20f443ff64b27a1c4c592c7592e6607c1763366df971e32332de9edbda1ed11d"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v4.0.0/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb9b2e8b09ac506ba56b192867724aaa9df59468beb9f335226ccf8a9d1ebf71"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
