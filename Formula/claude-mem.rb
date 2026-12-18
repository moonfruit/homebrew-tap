class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.13.0.tgz"
  sha256 "86bf4db9b20162d2c5c8efcd2cbec2793e7bd0e9385da1bb0d05c27810344e40"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "fbfa85ba0805e05a8accbb71c058ebcc7d6f219a88414544564c286cb64b4ad2"
    sha256               arm64_golden_gate: "79e81d7fe4e5a19c1d603596cf3c9ac7873a4b472de4006835862687c0fc8a84"
    sha256               arm64_tahoe:       "79e81d7fe4e5a19c1d603596cf3c9ac7873a4b472de4006835862687c0fc8a84"
    sha256 cellar: :any, arm64_linux:       "c817e74cac8c8cd68f6862f993bf5128a0a8309e767b1f31f39998f40475d353"
    sha256 cellar: :any, x86_64_linux:      "84f440883b75c3f44fa5d835cfc0fafbebb1bb984a93ae7af944fe93186dd39f"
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
