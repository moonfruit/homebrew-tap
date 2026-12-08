class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.2.6.tgz"
  sha256 "952c14e640cf19c1bca45bac496b34da7cabe5af07e736d5c996bf61e55e0d1a"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "fdd1689c15fd20120865272ef036e7f3c48b2d09ad40b41cc0670698eb2dba68"
    sha256               arm64_golden_gate: "45058486dc3a139d237bdebd2d4ce4bfaab6e90b6c3f7f6df759ae603ad5a237"
    sha256               arm64_tahoe:       "45058486dc3a139d237bdebd2d4ce4bfaab6e90b6c3f7f6df759ae603ad5a237"
    sha256 cellar: :any, arm64_linux:       "6b5312e5829ae1cd024cd827e43a7ad1fc56c5c3dbceb84b86815052c2504753"
    sha256 cellar: :any, x86_64_linux:      "726a02e074a09c2cb3506ea42c7804138ff18746b8466944920278f95ba4fc46"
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
