class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.20.1.tgz"
  sha256 "b0536f7883325a2665e4db50e46fe7dca105a917dd643ec8799a8be069bf83f8"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "e655edcd4d692b81091bbb862ac725f446df400efc80a828722ce5431172d498"
    sha256               arm64_golden_gate: "94ed5ac632990ad2b1a0366e789cd30d945a786cd687b8147321b67636e3dfb4"
    sha256               arm64_tahoe:       "94ed5ac632990ad2b1a0366e789cd30d945a786cd687b8147321b67636e3dfb4"
    sha256 cellar: :any, arm64_linux:       "ca2706e3ea58c3a8ea7cccf4e5083f5c044e235e0b865b5cac2fa4172495e221"
    sha256 cellar: :any, x86_64_linux:      "c26d69ac35e4ba913d22149345e40bebbde4522467416e89237c916568b0a6fb"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-mem --version")
  end
end
