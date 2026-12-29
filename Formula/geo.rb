class Geo < Formula
  desc "Manager for geo resources"
  homepage "https://github.com/MetaCubeX/geo"
  url "https://github.com/MetaCubeX/geo/archive/refs/tags/v1.1.tar.gz"
  sha256 "5429d31a1076918d868d7ff6d18a83bd4abe89e766c1ffeea048b47c4026f122"
  license "GPL-3.0-only"
  revision 3
  head "https://github.com/MetaCubeX/geo.git", branch: "master"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 2
    manifest_sha256 "e9f25ca40a257aff1eda6647c4545543599acb8aee80ad9caab2317bf092be67"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "51d3a2712b78d7112fe56cfdabbbacc2aedc75874d3097c2f077a38b309d9822"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "51d3a2712b78d7112fe56cfdabbbacc2aedc75874d3097c2f077a38b309d9822"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "493d626804a95c8de624e7b0e6d639877fcd0178577b0d24efe8ceaab0c92e65"
    sha256 cellar: :any,                 x86_64_linux:      "c3727bd0bd06396f52c513e04500f0cb3a27b9b02e9bdb9420b2b554ba213ad7"
  end

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/geo"
    generate_completions_from_executable(bin/"geo", shell_parameter_format: :cobra)
  end

  test do
    system bin/"geo", "--help"
  end
end
