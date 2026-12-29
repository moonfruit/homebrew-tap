class ImSelect < Formula
  desc "macOS Input methods selector"
  homepage "https://github.com/moonfruit/im-select"
  url "https://github.com/moonfruit/im-select/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "58ec2bf0f411a918ecab44204e069edaa5ed463320a8eca9e53be06e7ab909db"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 2
    manifest_sha256 "41dd08e6950f9b625ff577e7764a14cb07dde99b572501113d2db9033a3eda5b"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "fcfb539bf7d9410c91726789603001a81cfc2ec66ae2b2e587e91e05208d7097"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "849926596d94b2c4558c4e4e573e435e5fd0a382e9ea785e1f6a6933e87eae3e"
  end

  depends_on :macos

  def install
    system "make", "PREFIX=#{prefix}", "install"
  end

  test do
    assert_match(/com\.apple\.keylayout\.(ABC|US)/, shell_output(bin/"im-select"))
  end
end
