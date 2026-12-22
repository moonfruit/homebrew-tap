class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.18.0.tgz"
  sha256 "5c3e5b750a392c795cc29b9e52be8789c94fc1b5687f02a6e6486fb5f165fe62"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "c12d421e0a00e0d8c9cb4c79a9e44bf197dfed9b6f46c5590cd87812f5398c46"
    sha256               arm64_golden_gate: "9c943c65b8dcdb40663acad8a27ff85190d35d2092ee2e9cd98c8158aad4cf36"
    sha256               arm64_tahoe:       "9c943c65b8dcdb40663acad8a27ff85190d35d2092ee2e9cd98c8158aad4cf36"
    sha256 cellar: :any, arm64_linux:       "34e707d111b2593a94c75622968e59a80c5a7d0e49edb17d1f5f242ea4f05224"
    sha256 cellar: :any, x86_64_linux:      "15fe2c9d72255e2a6dae407e540532a3d6044d98ffb6e3bdb2dc361218d1534f"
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
