class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-18.0.1.tgz"
  sha256 "83916572afc1363e3578145dd5ab6c7f0464d7c5a3f4e6ed85af39c5cf8cea7d"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "c887cbe4ed0af2fd69b5e28cb507db660e6b1bc8c899426270f397b615703d12"
    sha256               arm64_golden_gate: "fab38512d9e8efe34fae1823809c667537daeef0c8a75928071a8b12c2a367fa"
    sha256               arm64_tahoe:       "fab38512d9e8efe34fae1823809c667537daeef0c8a75928071a8b12c2a367fa"
    sha256 cellar: :any, arm64_linux:       "a1d9fcff85f7c5f9dbc4d0a3e31ef9d553eedbbfdb1b21882e6828914b5de6da"
    sha256 cellar: :any, x86_64_linux:      "cc4475b442bf99343c5af648f8c002b78bc109ffde23d7c0d8c4c32f432cb07c"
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
