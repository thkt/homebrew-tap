class Scout < Formula
  desc "Search with Parallel or Brave, fetch pages, and explore GitHub"
  homepage "https://github.com/thkt/scout"
  version "3.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v3.0.2/scout-aarch64-apple-darwin.tar.gz"
      sha256 "822754e391a1a0065fcf855c41fd23d4ff4af658aa5b017f3a88e670fe2461c3"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v3.0.2/scout-x86_64-apple-darwin.tar.gz"
      sha256 "6f4d6605ac7136d11517d92ffd3c35392c53618bd313daf9d719ad0319d8ccac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v3.0.2/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c6cadf25deb021aeeff19935fa96be56f654a0ac119d7113e5145baf59dc258b"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v3.0.2/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "78e2b6296e9983fdc0235fca9b18211a2c623d057e82b687fb560f84d6a3263e"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
