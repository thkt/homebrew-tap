class Scout < Formula
  desc "Search with Parallel or Brave, fetch pages, and explore GitHub"
  homepage "https://github.com/thkt/scout"
  version "3.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v3.0.3/scout-aarch64-apple-darwin.tar.gz"
      sha256 "bfb30fdf23d1d4c4f5da199d64ab5eb25eb9741e21d412bf629590a491b95ed1"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v3.0.3/scout-x86_64-apple-darwin.tar.gz"
      sha256 "495054fcc319ac3dd0e891faf93103789a29245bdc10e0dc1c24d2030407c1a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v3.0.3/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d0b18acddb24ffae16e0b7260091b9fffff6585c36aff1c0b28f106d9c8e734e"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v3.0.3/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5a82b0f40e2a4c5c7fde72bc98958f796b3d1400f3cb7b8def8dd4bc18baca2f"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
