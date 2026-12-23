class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.18.0.tgz"
  sha256 "5c3e5b750a392c795cc29b9e52be8789c94fc1b5687f02a6e6486fb5f165fe62"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "68119259a4a65473c22eaba86c9c7b5a453e451ec7e27cb2d39adda74590212d"
    sha256               arm64_golden_gate: "13d6fb0557fb9acfd0bf06c9978f4ad3c587c5f2f6f69e807b835d8971cc6343"
    sha256               arm64_tahoe:       "13d6fb0557fb9acfd0bf06c9978f4ad3c587c5f2f6f69e807b835d8971cc6343"
    sha256 cellar: :any, arm64_linux:       "8756a7ad5038d714bef88eb2df29cdf4da06ba7e69bc6cd2b28812bb6b106db6"
    sha256 cellar: :any, x86_64_linux:      "889bc5e7d87d51c2a308d70240ee19701a152a069a5c8ab6824ef39e35fbb8cf"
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
