class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.2.3.tgz"
  sha256 "ea22b23829530a0bb8ce6a863754215874e958fa0d0f1360fae725457656c228"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "272a561bbb032b15469905c623b12bc5cd6c51980683d593f74a74891f38daa2"
    sha256               arm64_golden_gate: "f70c40b292eb78e16efe0f10525977970240c74876c278cdeb574cce32f2230b"
    sha256               arm64_tahoe:       "f70c40b292eb78e16efe0f10525977970240c74876c278cdeb574cce32f2230b"
    sha256 cellar: :any, arm64_linux:       "045c76498121de65b0224af134ce3f8887341a1859e804ae86c47c5326dcafe5"
    sha256 cellar: :any, x86_64_linux:      "c955e2e05e9bf622beba4b094b602a2fb5e7757879b70d1ffc1e4e56d2e6d642"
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
