class Scout < Formula
  desc "Search with Parallel or Brave, fetch pages, and explore GitHub"
  homepage "https://github.com/thkt/scout"
  version "3.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v3.0.0/scout-aarch64-apple-darwin.tar.gz"
      sha256 "ef797dbb634f4eec941a47be2a7854eaad6f3297c04706691b4ba66a692d8b87"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v3.0.0/scout-x86_64-apple-darwin.tar.gz"
      sha256 "ce7104de39f1fe559efc4d88a291f105e4b82b38362c82842125a91679d01672"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v3.0.0/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "52871cf1687f4797b24f853a3fa07c5efa02d0dfd9cc1012d863d88c66c0890c"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v3.0.0/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f4e46b73e7170da9347098b56160506d0d62d3ea6fab0b5db16570fb825144ff"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
