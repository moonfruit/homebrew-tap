class Impl < Formula
  desc "Go method stub generator"
  homepage "https://github.com/josharian/impl"
  url "https://github.com/josharian/impl/archive/refs/tags/v1.5.0.tar.gz"
  sha256 "d97ef0f70d877fe1b83e971d70bacc5c3b179fb42b0dde08f53bedad7957ac73"
  license "MIT"
  head "https://github.com/josharian/impl.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 3
    manifest_sha256 "29780d9472dac54c42d4776b6fa3daaf1540cd033fcc6d0c645466451de4760c"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "e3c31112445d28eb88b2a480ce0cbc6cab3205ae0fdbb65b83ebacc1955d3558"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "e3c31112445d28eb88b2a480ce0cbc6cab3205ae0fdbb65b83ebacc1955d3558"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "e74051a50759d4a58d548a407879ea238fca68be3770db883a4cd68b4fe4af46"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "b9ec3707e1be2ab44b765a6fb0362295cf1eeecbbc399761c3c6f81ba4d83fb4"
  end

  depends_on "go"

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w", output: libexec/"impl")
    (bin/"impl").write_env_script libexec/"impl", GOROOT: "${GOROOT:-#{formula_opt_libexec("go")}}"
  end

  test do
    system bin/"impl", "Test", "io.Reader"
  end
end
