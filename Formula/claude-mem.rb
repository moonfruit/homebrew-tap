class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.17.0.tgz"
  sha256 "8b46e48f8800c1ac6434ac661d200de03436f3f72b8ff3ecb00b8a52e103333c"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "8e694b352468b8deb6c01663f40e78d15f64d6cd5175d09d773a46f7cfa117a7"
    sha256               arm64_golden_gate: "7602a4933753f6b800c428eba45401099f0b18c07b23eda54c3cf3a42cb29957"
    sha256               arm64_tahoe:       "7602a4933753f6b800c428eba45401099f0b18c07b23eda54c3cf3a42cb29957"
    sha256 cellar: :any, arm64_linux:       "7b3818d2d97ef0ef36f5bb7b28fdccd4df655b1fe978927cfee822fd212f20e2"
    sha256 cellar: :any, x86_64_linux:      "c6ae3807a4a0e48d3410b1e1c7cf6fa04353577e4e929c44a27721faf10fb654"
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
