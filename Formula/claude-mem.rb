class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.2.6.tgz"
  sha256 "952c14e640cf19c1bca45bac496b34da7cabe5af07e736d5c996bf61e55e0d1a"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "1cff111d784480e5d18bfb53ad601e7728d39f2b1254181f6e49f4b60aa3ecb0"
    sha256               arm64_golden_gate: "fe4c7e08f8dd7632ecbc9602cedd13f049ca63976d6bfbf6d93eceacc8b4e3ff"
    sha256               arm64_tahoe:       "fe4c7e08f8dd7632ecbc9602cedd13f049ca63976d6bfbf6d93eceacc8b4e3ff"
    sha256 cellar: :any, arm64_linux:       "0111ddff77d08711f64ccc7bc5667d57945a6371088a0da65027c1b28c3ec62a"
    sha256 cellar: :any, x86_64_linux:      "a4455ff5ef6786476644a166865fbc9518fc5eaffbda62c8818090bf1b100a3c"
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
