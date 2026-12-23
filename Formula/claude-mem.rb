class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.18.1.tgz"
  sha256 "5cd396d33721820c4e848360cf591f121c54b6480cb9cea57fb3c2d283c4895d"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "b81645f7d45369dfbd585e6c7849add617ddef610f2a8051fddcbbf8fa3c7968"
    sha256               arm64_golden_gate: "6d5ff63c80b13915b6a79562ed20eb1f7649b83682a8d49313a17e699905aea9"
    sha256               arm64_tahoe:       "6d5ff63c80b13915b6a79562ed20eb1f7649b83682a8d49313a17e699905aea9"
    sha256 cellar: :any, arm64_linux:       "06ff8e66e2553558935a25ba959acaa455ea3e5f95de82c98992603285a90237"
    sha256 cellar: :any, x86_64_linux:      "11f480f1471af7c740e7b0e85eb2012003d61421842f29d26bcd984749676898"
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
