class Gitee < Formula
  desc "Command-line interface for Gitee"
  homepage "https://gitee.com/oschina/gitee-cli"
  url "https://gitee.com/oschina/gitee-cli/archive/refs/tags/v0.3.4.tar.gz"
  sha256 "8a90b751c2409a96cd5ec2fa9b3fc53b5f1dd1e0813d7773ce761331aaf6eba9"
  license "MIT"

  livecheck do
    url "https://gitee.com/oschina/gitee-cli.git"
  end

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "38244cba03da4d2af926b67057d656d3539cae76c72bfe20900dc084712adeab"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "ed3578e2adde4da0e05fa61765cf605e07e1fbe6fddb30491381ec83f535db95"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "ed3578e2adde4da0e05fa61765cf605e07e1fbe6fddb30491381ec83f535db95"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "1e637d467c2dc546b14ff47dd1b0b787cbabbb8cddc63c942b4898d727fb96d3"
    sha256 cellar: :any,                 x86_64_linux:      "1b12730ee79d317fb96780472868d99b0065d679a24deaa13c0498672345da25"
  end

  depends_on "go" => :build

  def install
    build_pkg = "gitee.com/oschina/gitee-cli/internal/build"
    ldflags = "-s -w -X #{build_pkg}.Version=v#{version} -X #{build_pkg}.Distribution=homebrew"
    system "go", "build", *std_go_args(output: bin/"gitee", ldflags:), "./cmd/gitee"
    generate_completions_from_executable(bin/"gitee", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitee --version")
    assert_match "gitee-pr", shell_output("#{bin}/gitee skills list")
  end
end
