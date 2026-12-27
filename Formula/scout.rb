class Scout < Formula
  desc "Search with Parallel and fetch pages as Markdown"
  homepage "https://github.com/thkt/scout"
  version "6.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.1.1/scout-aarch64-apple-darwin.tar.gz"
      sha256 "570865348bb46deac579a21597a214f6369aca1ae400b5e81e9afd7deedbf972"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.1.1/scout-x86_64-apple-darwin.tar.gz"
      sha256 "073416e59e30fcc5e046829d6411dfaf0ca7fa47a8256116c125058249932921"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thkt/scout/releases/download/v6.1.1/scout-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d0dd8757c09de8dfd3b00c56d5a141f6e51ab508682e69fa38d8de04dc56c986"
    end
    on_intel do
      url "https://github.com/thkt/scout/releases/download/v6.1.1/scout-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "671dfc0110266525c031cb4eddadf211d9f764298d1f313e3a8e3ca7499c175d"
    end
  end

  def install
    bin.install "scout"
  end

  test do
    assert_match "scout", shell_output("#{bin}/scout --help 2>&1", 0)
  end
end
