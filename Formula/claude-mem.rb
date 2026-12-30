class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-18.1.2.tgz"
  sha256 "e3497729a0b018e12572c8636c2367db5f34264b2d584d511561561a6e3cc759"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "601d2bc803a4a4232b66f472d432cadd793f2ef4db6e2518fc0a64a2656374ea"
    sha256               arm64_golden_gate: "74af700ca2ac29bd45b75c47848718c9dca9262f8fe5c43bc5a6841929e57ed7"
    sha256               arm64_tahoe:       "74af700ca2ac29bd45b75c47848718c9dca9262f8fe5c43bc5a6841929e57ed7"
    sha256 cellar: :any, arm64_linux:       "547acd5943bee7e700276f6be061c9e12d5ee5188c4bff4fe77924f8850092ba"
    sha256 cellar: :any, x86_64_linux:      "e76e89e637295031aeaa29426866baaa8eef6e9d283a60bfc6673f8d0b11227e"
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
