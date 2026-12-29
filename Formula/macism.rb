class Macism < Formula
  desc "Reliable CLI macOS input source manager"
  homepage "https://github.com/laishulu/macism"
  url "https://github.com/laishulu/macism/archive/refs/tags/v4.0.0.tar.gz"
  sha256 "f6bb3b7d88e86fc484fd7f0396210c50286d7374a9996c8aa2b39995f51b09bf"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 1
    manifest_sha256 "af1470b6c978fe3aac215b2a8fba5755a884885b6c7ab39c91e25485be34a778"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "118de26dbefa0034b3107a93cd2b8e7fc54358416dac9fb8969c7f2a59264353"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "6a409e3c98f5ea3e74e19d2b8f77b916b12a75a3d39ad3db8ae311adad79acf9"
  end

  depends_on :macos

  def install
    system "make", "macism"

    bin.install "macism"
  end

  test do
    assert_match(/com\.apple\.keylayout\.(ABC|US)/, shell_output(bin/"macism"))
  end
end
