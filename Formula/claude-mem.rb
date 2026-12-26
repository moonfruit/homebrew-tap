class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.20.5.tgz"
  sha256 "9785db85968a3119c5a9b96b94c443198747320b59442e6c45ad731a06a5299a"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "9e818b3dffbac5df56088443c397fda31ddf5634b6ae5fd934a0f0835ad72a84"
    sha256               arm64_golden_gate: "dc80648bd5e117ba91aa08f65da526229c42c93a26b1f4bd8d0b3286593025cd"
    sha256               arm64_tahoe:       "dc80648bd5e117ba91aa08f65da526229c42c93a26b1f4bd8d0b3286593025cd"
    sha256 cellar: :any, arm64_linux:       "2d73b5b7dbe81b3f152e918322ff69c8242ee0e0a9830d9170fdd87d569125fb"
    sha256 cellar: :any, x86_64_linux:      "186020dd1cb076c79d21ce5473dba698b8eb12205c712b764bc3bbf0a6cd5c32"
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
