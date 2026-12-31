class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-18.4.0.tgz"
  sha256 "077f0065b9bcfef2421a1590ccdcbcc982ef16837424a19b1b2aedea98a90007"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "8ce4c95ebe8d7211cd906fb5aab655e1b78d4689231114f2929ca22198ba7def"
    sha256               arm64_golden_gate: "ad71dd24e5c3cffab7376fe6001d9ba8adb475b7c37c96fd01ad62cc3bdb9c5d"
    sha256               arm64_tahoe:       "ad71dd24e5c3cffab7376fe6001d9ba8adb475b7c37c96fd01ad62cc3bdb9c5d"
    sha256 cellar: :any, arm64_linux:       "130d652f0196dc9ec347b2814f7273f216af1da5842d6c8c89be783b10f5bf07"
    sha256 cellar: :any, x86_64_linux:      "4240700e92ecc2ec4f0a68c93c829ffba2844b811a594fa84bc47e787e2f571c"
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
