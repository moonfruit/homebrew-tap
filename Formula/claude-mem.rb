class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.20.4.tgz"
  sha256 "0ec92655e54db444fe852cacb5b512a6fbdcdcb78fe3255ebab43bae96ffcef1"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "26666ec1cafb9115d7a97d266c25df0c90ee12ffbe76174d900408fb5f8e8e6e"
    sha256               arm64_golden_gate: "3a9ff14973d2cf72946f44af568f94cd17c8c82c29aad8245c84b49888b0159b"
    sha256               arm64_tahoe:       "3a9ff14973d2cf72946f44af568f94cd17c8c82c29aad8245c84b49888b0159b"
    sha256 cellar: :any, arm64_linux:       "edee1df59f55c064932b8aad4e5db979e1b19c8d0cdc4c6d012d8d994a70d963"
    sha256 cellar: :any, x86_64_linux:      "04788b6ac8794c92aeae19cc9001942f8cacb607591b3027e28e1a16523a90bf"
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
