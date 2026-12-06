class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.2.4.tgz"
  sha256 "c61a9542a1ffc85f78eb990de38e4eb7517f910d965266e61dc8002973ed2098"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "547f642f1ba6a0aacaecdbc8705fe14d8dee728c7535ca677e1d4d917bbdc2ad"
    sha256               arm64_golden_gate: "dbe78c0a491610752484ce6d2b79e0aa78cd835ae462c66552acf3af5160cf16"
    sha256               arm64_tahoe:       "dbe78c0a491610752484ce6d2b79e0aa78cd835ae462c66552acf3af5160cf16"
    sha256 cellar: :any, arm64_linux:       "67fb87017b922e137624ed65b9f031b8c40e3aa480f29ec12303bafce6463d9a"
    sha256 cellar: :any, x86_64_linux:      "8e9fda6591a9bcad2b5b5abe53b5777de5156d5838d533dbfbc6658b6b4349af"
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
