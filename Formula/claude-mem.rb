class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.2.0.tgz"
  sha256 "966f0adfad6e574b87f7729c75601967abad1fe2d4dc82b4242835b689fe88f8"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "977e4fbb226f66aec96bbe7a99c75aef1d61cee257fdae6c4ef4496b57b8cb3b"
    sha256               arm64_golden_gate: "71f6b7a47e8c5c7f36b64ced802b5a7daf49050622bf2ca43daac90a7e1f159b"
    sha256               arm64_tahoe:       "71f6b7a47e8c5c7f36b64ced802b5a7daf49050622bf2ca43daac90a7e1f159b"
    sha256 cellar: :any, arm64_linux:       "f54ea10a7b5f018bf176c83a7a0921e99c6f441753d084250d10d94254b875fd"
    sha256 cellar: :any, x86_64_linux:      "865becb6a27e18de9b36e250f5cede0171ed2d7f7c8a5acbd7ca8fc7823cbc99"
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
