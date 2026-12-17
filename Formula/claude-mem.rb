class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.11.0.tgz"
  sha256 "514b1996ad19776558a096ac346b80b3abc7b1b9612a373c73ff66f8fd89a9dd"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "84829f631bc04c68b4da43e734cf035e8d55fc3e9aff6f19d01fbab7dc4878c5"
    sha256               arm64_golden_gate: "9f7ead0e0a1606ba2209a53123c15a249b154097764db988319f64903ea85028"
    sha256               arm64_tahoe:       "9f7ead0e0a1606ba2209a53123c15a249b154097764db988319f64903ea85028"
    sha256 cellar: :any, arm64_linux:       "dc4412d139be8e964b469abefacc280cabc72deb1b8bbbe7dad55b886da1699d"
    sha256 cellar: :any, x86_64_linux:      "289f0cb9e265359bab733a6e09eeaeebcebbe503449521ebe0e50f2ef638100a"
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
