class OfficecliBundled < Formula
  desc "Read, edit, and automate Office documents (.docx, .xlsx, .pptx)"
  homepage "https://github.com/iOfficeAI/OfficeCLI"
  url "https://github.com/iOfficeAI/OfficeCLI/archive/refs/tags/v1.0.165.tar.gz"
  sha256 "48f2c90c02b0277fa0fb774a73fc9e58ad3218b2a4e27ecbfc51969b53bc2b89"
  license "Apache-2.0"
  revision 1

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "fa98072ab32d7e25060747d024ba8faf8d47646d91858d188173d23f13750a50"
    sha256 cellar: :any, arm64_golden_gate: "be8c4837c5f536106301a58c119c3603ef7c31fda687cb47cbf16fba7dd8c5b5"
    sha256 cellar: :any, arm64_tahoe:       "ff8c2afd53edb3a9064d869c8e85e061e6be1eeeb2fbff81e5431cbb054ddfd4"
    sha256 cellar: :any, arm64_linux:       "2be4cb9c32d97b3d64f84eceb94c1debcd5d847d4ea285fc1edae4c9653b63d3"
    sha256 cellar: :any, x86_64_linux:      "9eead016977ec438f94b10867f36370b1276cfd570b19d177976e2f7a032a473"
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
