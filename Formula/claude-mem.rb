class ClaudeMem < Formula
  desc "Persistent memory compression system for Claude Code"
  homepage "https://github.com/thedotmack/claude-mem"
  url "https://registry.npmjs.org/claude-mem/-/claude-mem-17.20.1.tgz"
  sha256 "b0536f7883325a2665e4db50e46fe7dca105a917dd643ec8799a8be069bf83f8"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "b46b9a680d6aff0419721e5d51e63fa1dcb102f579026741f961043efbfdfc1a"
    sha256               arm64_golden_gate: "50f09ab834f8a2fbdd4ea3b5cef037882f0647a378cd0d96a20d1392fadba73c"
    sha256               arm64_tahoe:       "50f09ab834f8a2fbdd4ea3b5cef037882f0647a378cd0d96a20d1392fadba73c"
    sha256 cellar: :any, arm64_linux:       "3448c5b464620f3c00226222470e71226f7031f1aa172ae3c90d4959919b8ea7"
    sha256 cellar: :any, x86_64_linux:      "daa91a57fe660cdb769b40ee0c2a5d558e6ab4350bcda5529e35c982fcd50140"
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
