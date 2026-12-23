class Remindctl < Formula
  desc "Fast CLI for Apple Reminders"
  homepage "https://github.com/openclaw/remindctl"
  url "https://github.com/openclaw/remindctl/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "23ef8f7430618fc558631ad9262ab08640dce40cb04f2b55ad965872c1bec120"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "cfcc18ef70290b7694980555affbb13b6f8321b32d383f0ff50681b2a50568af"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "1c9a3b06cb52e376a0fc2221ee603c69592ae6d2e52066652e4f76c94873b0de"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "2b8a35c9b990261d18f7377c7998fcc778d9a434128b35ef8cb381ea8fd13b48"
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
