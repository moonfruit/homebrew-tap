class Gitee < Formula
  desc "Command-line interface for Gitee"
  homepage "https://gitee.com/oschina/gitee-cli"
  url "https://gitee.com/oschina/gitee-cli/archive/refs/tags/v0.3.4.tar.gz"
  sha256 "8a90b751c2409a96cd5ec2fa9b3fc53b5f1dd1e0813d7773ce761331aaf6eba9"
  license "MIT"

  livecheck do
    url "https://gitee.com/oschina/gitee-cli.git"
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
