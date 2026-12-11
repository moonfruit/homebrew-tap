class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.3.5.tgz"
  sha256 "430e03e7b0f57a3ec1433172e077d9c5019229913ec2ac2b6651e23706514e7c"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "0dfc90ea84c33c946c27b6fc60a3f9847afa515474f66d1d890150a3bd4c6cd9"
    sha256               arm64_golden_gate: "b01244fea71bf7d513c1f897040faf43ab6f1a6f5f1cfd5b7a4513aeee3752c3"
    sha256               arm64_tahoe:       "b01244fea71bf7d513c1f897040faf43ab6f1a6f5f1cfd5b7a4513aeee3752c3"
    sha256 cellar: :any, arm64_linux:       "ca9b6a8126461d3ed7b8d495b232d1058f73fa33371ffd878031492e5a30aadb"
    sha256 cellar: :any, x86_64_linux:      "5a784454da0ddac5874ef9818469323355040e16fb7113140e4d76f6a0582448"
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
