class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.3.1.tgz"
  sha256 "cd625393e5109020c0ad034eec5487db22a7c7f555c06ab28a27eb2db2981347"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "dab2edf058e805fe27a98f250d7d3a2ff9013fcbaccf662d2c09a7ecfdb35c85"
    sha256               arm64_golden_gate: "3227cea0330b025882d06c06ea8b0a216d47e1f7b70618bcafb5cb8a59a4b1a4"
    sha256               arm64_tahoe:       "3227cea0330b025882d06c06ea8b0a216d47e1f7b70618bcafb5cb8a59a4b1a4"
    sha256 cellar: :any, arm64_linux:       "27fc3f8528228cf2d37b3b80a06dd4f933abd076fc5e43bea4e7b7e4d8ee0d30"
    sha256 cellar: :any, x86_64_linux:      "d5c0f763ada7f72318d026e0da040d7f766d2755df01660f10d0c99440018af7"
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
