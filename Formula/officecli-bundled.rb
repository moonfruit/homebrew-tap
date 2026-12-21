class OfficecliBundled < Formula
  desc "Read, edit, and automate Office documents (.docx, .xlsx, .pptx)"
  homepage "https://github.com/iOfficeAI/OfficeCLI"
  url "https://github.com/iOfficeAI/OfficeCLI/archive/refs/tags/v1.0.165.tar.gz"
  sha256 "48f2c90c02b0277fa0fb774a73fc9e58ad3218b2a4e27ecbfc51969b53bc2b89"
  license "Apache-2.0"
  revision 1

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "9a0cf7c100703b01d919011351a45d7a0381af55f5b866b29d43ac12c5aafad3"
    sha256 cellar: :any, arm64_golden_gate: "40015439ac55b764800ec466a3ce180be70dbbae64e987b88e2bb5ca21317e88"
    sha256 cellar: :any, arm64_tahoe:       "5543dbf99e10be3a910f983d74fc5cb83db4fadb23c8056831606b9183549d6d"
    sha256 cellar: :any, arm64_linux:       "c18e44610af2ad7a20b1a57f75c895ab0b36558e0798511aad219948ccc007fe"
    sha256 cellar: :any, x86_64_linux:      "a27abdf2cc545593c18b080b846e20fdac33b3195d46c9131446853a0bf8d9e4"
  end

  depends_on "dotnet@10" => :build
  depends_on "brotli"

  on_linux do
    depends_on "icu4c@79"
    depends_on "libunwind"
    depends_on "openssl@4"
    depends_on "zlib-ng-compat"
  end

  conflicts_with "officecli", because: "both install an `officecli` binary"

  deny_network_access!

  def fetch
    system "dotnet", "restore", "src/officecli/officecli.csproj", "--use-current-runtime"
  end

  def install
    ENV["DOTNET_CLI_TELEMETRY_OPTOUT"] = "true"

    dotnet = Formula["dotnet@10"]
    args = %W[
      --configuration Release
      --framework net#{dotnet.version.major_minor}
      --self-contained
      --no-restore
      --output #{libexec}
      --use-current-runtime
      -p:DebugType=embedded
      -p:EnableCompressionInSingleFile=true
      -p:Version=#{version}
    ]
    system "dotnet", "publish", "src/officecli/officecli.csproj", *args
    bin.install_symlink libexec/"officecli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/officecli --version")
    system bin/"officecli", "create", "test.docx"
    assert_path_exists testpath/"test.docx"
    system bin/"officecli", "add", "test.docx", "/body", "--type", "paragraph", "--prop", "text=Hello from Homebrew"
    output = shell_output("#{bin}/officecli view test.docx text --json")
    assert_match "Hello from Homebrew", output
  end
end
