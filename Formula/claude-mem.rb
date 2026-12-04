class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.2.1.tgz"
  sha256 "0e3d8e2fa317bafd53eb5b6be98b4810c12b59ba8274edfdd40a794112834431"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "9a80f0b53235121fc96bbd9b40d53c21db8d12e770c9e13f41b0c26e273494d8"
    sha256               arm64_golden_gate: "23c4e1179f7d7d9720a36fa5e3ab5ab5fd0551c01250d4c2a0ad80056bc97e9f"
    sha256               arm64_tahoe:       "23c4e1179f7d7d9720a36fa5e3ab5ab5fd0551c01250d4c2a0ad80056bc97e9f"
    sha256 cellar: :any, arm64_linux:       "30914d70b224e4164a5df806c344590397b8794154f848a0be3c6058981a3338"
    sha256 cellar: :any, x86_64_linux:      "528295107f1b8aa8da00a4867cff225b70379677b2b566642a13db2bc46d3c49"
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
