class Remindctl < Formula
  desc "Fast CLI for Apple Reminders"
  homepage "https://github.com/openclaw/remindctl"
  url "https://github.com/openclaw/remindctl/archive/refs/tags/v0.3.10.tar.gz"
  sha256 "81c71201308ffa68c1f820b619736a58e1c7fe82a55d051d83dc742fe8d88451"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "6c18cb5d295c8af2beb73a5784a41beb24459ad013d2010c65e1aeba8ae3143d"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "6dd92dccf573fabe723da48a8516f9ba0206bd8aafbfd1ba41758cf583e9cd5c"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "ae76fc8eb1d3c7f0c8ab1fb77442f635d68e00dc2a0b2960891824b7efc80350"
  end

  depends_on xcode: ["16.0", :build]
  depends_on :macos

  def install
    system "bash", "scripts/generate-version.sh"
    system "swift", "build", "--disable-sandbox", "-c", "release", "--product", "remindctl"
    bin.install ".build/release/remindctl"
  end

  def caveats
    <<~EOS
      remindctl needs Reminders access.
      System Settings > Privacy & Security > Reminders
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/remindctl --version")
    assert_match "Manage Apple Reminders", shell_output("#{bin}/remindctl --help")
  end
end
