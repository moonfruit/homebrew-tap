class Macism < Formula
  desc "Reliable CLI macOS input source manager"
  homepage "https://github.com/laishulu/macism"
  url "https://github.com/laishulu/macism/archive/refs/tags/v4.0.0.tar.gz"
  sha256 "f6bb3b7d88e86fc484fd7f0396210c50286d7374a9996c8aa2b39995f51b09bf"
  license "MIT"

  bottle do
    rebuild 1
  end

  depends_on :macos

  def install
    system "make", "macism"

    bin.install "macism"
  end

  test do
    assert_match(/com\.apple\.keylayout\.(ABC|US)/, shell_output(bin/"macism"))
  end
end
