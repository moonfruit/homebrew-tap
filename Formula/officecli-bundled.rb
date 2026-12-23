class OfficecliBundled < Formula
  desc "Read, edit, and automate Office documents (.docx, .xlsx, .pptx)"
  homepage "https://github.com/iOfficeAI/OfficeCLI"
  url "https://github.com/iOfficeAI/OfficeCLI/archive/refs/tags/v1.0.166.tar.gz"
  sha256 "7170a036d7c27f78181968c3ed54d7b4368723885ca4cae4d18f0d57e70d8505"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "6e41be87139897b070453fc1e9ad9033055d274f79584a993025c04698e614e8"
    sha256 cellar: :any, arm64_golden_gate: "c5fe4dc8cac12dda66753bdc6fe8a805a30521b5c9a88bc9834f530d735bdf45"
    sha256 cellar: :any, arm64_tahoe:       "088b4a98f4a88ba52843c0763337525bd3b6ef5aeaeb5009b8139ea30f3f240c"
    sha256 cellar: :any, arm64_linux:       "1afc549c9a9f0b12e3bb00ee657f0cdd74ba0dae87b0a605bbd03c9ed9e1dda2"
    sha256 cellar: :any, x86_64_linux:      "62f1c04df608f733f8d830e3fe0d68c2b837a5ce4fcf6c0ee448d46ea7065b96"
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
