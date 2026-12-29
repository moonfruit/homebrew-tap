class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-18.0.1.tgz"
  sha256 "83916572afc1363e3578145dd5ab6c7f0464d7c5a3f4e6ed85af39c5cf8cea7d"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "90c2f91daad3a63ec0c0892fe23dbcc7f616218b61232e8cf158f81325d22b45"
    sha256               arm64_golden_gate: "f2e328dcd52b8f5bda59b675f0761cdee7bc64f475a12018693924e50ee79532"
    sha256               arm64_tahoe:       "f2e328dcd52b8f5bda59b675f0761cdee7bc64f475a12018693924e50ee79532"
    sha256 cellar: :any, arm64_linux:       "a240c7d18deae1cbdc994c82bb799c196ec50439145dde3b1d57be16ac09b68b"
    sha256 cellar: :any, x86_64_linux:      "e7fc8f355cdb9d2b6b78fc03ca98b8a106b1a1f83718b22f31f6e07da6fa4a88"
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
