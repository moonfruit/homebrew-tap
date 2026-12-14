class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.4.1.tgz"
  sha256 "a61d2edb7676b79758fed343018210b3c9f02c10de9c061de33510cd88c8f44d"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "81326f6c478cdd30aba0b4c9911e3e2bc744a69557e0c730facef373ea1841a9"
    sha256               arm64_golden_gate: "2421281f25932f592c59a2254fd62d6389d4fd7a074df955ad6d68d1a1cf95f9"
    sha256               arm64_tahoe:       "2421281f25932f592c59a2254fd62d6389d4fd7a074df955ad6d68d1a1cf95f9"
    sha256 cellar: :any, arm64_linux:       "6f242efd546cac78dc9acbba74422e5158cc748b2ed8fc6b5fa757caa1e7cd51"
    sha256 cellar: :any, x86_64_linux:      "bcf69993d113f172540e92a1ba79ebfc75031aec7e6272ed5a4f5790fb59feb6"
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
