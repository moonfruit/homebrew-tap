class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.8.0.tgz"
  sha256 "366242aba2d6170414fd519f761384ca120b7aa0955df13a0daae4d9d1191dc1"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "40ab8933e011a94106d910b084641983b2304524bd21b4515650d2a26506fbe1"
    sha256               arm64_golden_gate: "19f73f2795c3eba29deede6bac3444e71bdd07a30cbdd1d4e5844917b36d3acd"
    sha256               arm64_tahoe:       "19f73f2795c3eba29deede6bac3444e71bdd07a30cbdd1d4e5844917b36d3acd"
    sha256 cellar: :any, arm64_linux:       "a8581b16697635e5de4d2cc29503a26eaa77b62d31dec6a697e8a97c9fc82b21"
    sha256 cellar: :any, x86_64_linux:      "47a815e04ae610f7ee78d105f2269d12eb4303143d2fc97c24a080b2f28aec27"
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
