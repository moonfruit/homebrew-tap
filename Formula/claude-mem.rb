class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.3.5.tgz"
  sha256 "430e03e7b0f57a3ec1433172e077d9c5019229913ec2ac2b6651e23706514e7c"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "f786f564ad114e327e7cae7e83d1feacc5183b072e9e10de573f6cc3ab725cd6"
    sha256               arm64_golden_gate: "1a3d18a4d1f3c119c2096009e751462785d2e8ca9af73222d4ab78c75c3998ed"
    sha256               arm64_tahoe:       "1a3d18a4d1f3c119c2096009e751462785d2e8ca9af73222d4ab78c75c3998ed"
    sha256 cellar: :any, arm64_linux:       "f5e9854ba8e24c731bfd6f932aadbf4997fe7df2149fe41e7ca7ce3f37daaa2d"
    sha256 cellar: :any, x86_64_linux:      "f41458f7eafc50841c9ab99dc23a05b3b03ebd5cec89ccfd71c228c3638abed7"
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
