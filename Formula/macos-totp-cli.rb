class MacosTotpCli < Formula
  desc "Simple TOTP CLI, powered by keychain of macOS"
  homepage "https://github.com/simnalamburt/macos-totp-cli"
  url "https://github.com/simnalamburt/macos-totp-cli/archive/refs/tags/v1.1.4.tar.gz"
  sha256 "c70057bfc159e79509c46ffa33af460844b7a1733765a22c4ac5faf6e20fdf10"
  license any_of: ["Apache-2.0", "MIT"]

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 2
    manifest_sha256 "d496767c2647c82af51fa51643a4fb2b5246bf7627ffb695d753b770ea185e2b"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "14417374956d935f3488da8f9eeabf31f2f27c3a61f980890ff68cc7741b3fd2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "985e089a464dce7b0d018eb0157b96a7d0b3267c61813b77c3ea3d43cb5b0728"
  end

  depends_on "go" => :build
  depends_on :macos

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w", output: bin/"totp")
    generate_completions_from_executable(bin/"totp", shell_parameter_format: :cobra)
  end

  test do
    system "#{bin}/totp", "--version"
  end
end
