class Remindctl < Formula
  desc "Fast CLI for Apple Reminders"
  homepage "https://github.com/openclaw/remindctl"
  url "https://github.com/openclaw/remindctl/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "23ef8f7430618fc558631ad9262ab08640dce40cb04f2b55ad965872c1bec120"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "2dcf9c569716730629b6a03df44ac8746f964a9a8ac8202f01087a6243e4fd33"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "0e4cc4552d5acff86517e2ba90382606874b1d9c6fa94ece5b869302ed19868a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "a4eca4c73c452e0385e69054938e2c4ae01d62060a42cd017fa514b533abe3cf"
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
