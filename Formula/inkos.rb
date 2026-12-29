class Inkos < Formula
  desc "Autonomous novel writing cli ai agent"
  homepage "https://github.com/Narcooo/inkos"
  url "https://registry.npmjs.org/@actalk/inkos/-/inkos-1.8.0.tgz"
  sha256 "d97eeaff9d0b01df995f7d2c5d495ee31bd411eb2fe75330959ae22ebba94498"
  license "AGPL-3.0-only"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 3
    manifest_sha256 "a1fcdbede858b96067e9cde1f4b60cde4d6ad2e02c201affceeb90444a4afbb7"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "97436eb3b5bbd6b6c3185535e2189267e962d9e2b7183875bfe246eeb1dd2dc3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "97436eb3b5bbd6b6c3185535e2189267e962d9e2b7183875bfe246eeb1dd2dc3"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "3d9a155a20183a67ec4e0d2d1f5b4fcc92503d8b21cd187c1c1b64e7c21aa474"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "3d9a155a20183a67ec4e0d2d1f5b4fcc92503d8b21cd187c1c1b64e7c21aa474"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inkos --version")
  end
end
