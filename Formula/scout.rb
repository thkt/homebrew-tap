class Scout < Formula
  desc "Search with Parallel and fetch pages as Markdown"
  homepage "https://github.com/thkt/scout"
  version "6.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.1.3/scout-aarch64-apple-darwin.tar.gz"
      sha256 "27437c8b9518c72987991785358c15bfd16fa55281219b400133b1ead276cb64"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.1.3/scout-x86_64-apple-darwin.tar.gz"
      sha256 "caae4bc27d55b73c8ef349bbd5b7ee444a561543e548bdadfa134691754ee220"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.1.3/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cedc22fb11be7368481ea56a8d7c1d8e05a8a884fd78f9b77233b914863653ef"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.1.3/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "090fcf866f6910f4692fbec7a36fc890e7b0e37215077beff3e8503a2c593152"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
