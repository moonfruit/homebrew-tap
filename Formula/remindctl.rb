class Remindctl < Formula
  desc "Fast CLI for Apple Reminders"
  homepage "https://github.com/openclaw/remindctl"
  url "https://github.com/openclaw/remindctl/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "1f19180b5a390bc4288da23526075deee425a1abd7842a05a5ae27f11e8ed7ba"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "5df171a2f59ca84b9223c4472c1b5dba84ff145bb366449066c277b5911eb7c4"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "64a4e4c50011c14cec1b116aa6ef429e251228c81849c98709575cc38f80fee5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "ad7cd40dccc89bd4def3456898388868de3de8c862c46ec1dcf2c380b4a7ed26"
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
