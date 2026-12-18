class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.13.0.tgz"
  sha256 "86bf4db9b20162d2c5c8efcd2cbec2793e7bd0e9385da1bb0d05c27810344e40"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "d387c9ac408bff4b5552058e3da47b07007dffb07bd51b1cb225044d94cdb26e"
    sha256               arm64_golden_gate: "227b9b1858d26dd8d35d3e13b21bf27b3be9c417149d2b9c01bd83b3e176c754"
    sha256               arm64_tahoe:       "227b9b1858d26dd8d35d3e13b21bf27b3be9c417149d2b9c01bd83b3e176c754"
    sha256 cellar: :any, arm64_linux:       "fb693fb80acf44eabee2568c072a267feab3f640edb3da04e648e69e9efe83a6"
    sha256 cellar: :any, x86_64_linux:      "ad964e9d2e89cabcc5a232a0d979d8e725f785b1b5dbd7d2162ec25104ec9605"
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
