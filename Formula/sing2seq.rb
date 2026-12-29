class Sing2seq < Formula
  desc "Transporter used to send sing-box logs to seq"
  homepage "https://github.com/moonfruit/sing2seq"
  url "https://github.com/moonfruit/sing2seq/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "b539cfb7fabd6f77200d990864b774d08829a90faaa5e265ff440eb0c11e555f"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 1
    manifest_sha256 "ebfd4f887198f3b037d9685e781315b1226f7431a34a2533ab01467083cf971e"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "47b82e502c59f7954727ae8f110a83cde14505051022b0dc5d0c2e859f118b94"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "47b82e502c59f7954727ae8f110a83cde14505051022b0dc5d0c2e859f118b94"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "a3c1ba643c488c9cb863ffda4e15161a60571b5b83090f2e6d42fe9d3d7f7b84"
    sha256 cellar: :any,                 x86_64_linux:      "2c9e836f59fc02c126a2f69a82c6f9932d7076b0990ba465decade6d48f21571"
  end

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./cmd/sing2seq"
    generate_completions_from_executable(bin/"sing2seq", shell_parameter_format: :cobra)
  end

  test do
    assert_match "sing2seq version #{version}", shell_output("#{bin}/sing2seq --version")
  end
end
