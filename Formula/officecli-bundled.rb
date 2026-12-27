class OfficecliBundled < Formula
  desc "Read, edit, and automate Office documents (.docx, .xlsx, .pptx)"
  homepage "https://github.com/iOfficeAI/OfficeCLI"
  url "https://github.com/iOfficeAI/OfficeCLI/archive/refs/tags/v1.0.167.tar.gz"
  sha256 "5fc0bb433114888faf138afa286efb2d2f0233dd9a05b9e4f47fc9b9a298eb23"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "601da10b149f6fa9468427a770f7e6766d826d61423f46486bab34f32d843358"
    sha256 cellar: :any, arm64_golden_gate: "ef065c155f7ee95f0859cde521dc6e15b754e29495bbb9baadca12c20603d5fd"
    sha256 cellar: :any, arm64_tahoe:       "b7e6ccddbb32ea37f3901d38010290bbf842e78017a0899f4a7492f170a3e4e6"
    sha256 cellar: :any, arm64_linux:       "8b2f68cf56b06dd9f150536206ccdb254ec83c808395b90a053510854ff5002c"
    sha256 cellar: :any, x86_64_linux:      "934e56bee547808742c49b9f0df33d077c7d18224265f60ddfed8b8ad82bc353"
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
