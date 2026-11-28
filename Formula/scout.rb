class Scout < Formula
  desc "CLI for Brave Search, page fetching, and GitHub exploration"
  homepage "https://github.com/thkt/scout"
  version "2.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v2.8.0/scout-aarch64-apple-darwin.tar.gz"
      sha256 "d963dd94618c4e7fc9e8ad423e69cf5b40ce27550de1373c8c8070cedf95f99f"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v2.8.0/scout-x86_64-apple-darwin.tar.gz"
      sha256 "13dd7c930b0931be6d1ecc1c661f429b8c9316b30bf15dc895f70790e0148954"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v2.8.0/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ede494833b37d19b5d44260e1ad4527799d096c2ffcd57724af960a78723329e"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v2.8.0/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "597a031e9e0f33de9720fbfdc4f6fe0d54d51d54c61679b5eb02e56978390874"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
