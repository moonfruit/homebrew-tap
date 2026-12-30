class OfficecliBundled < Formula
  desc "Read, edit, and automate Office documents (.docx, .xlsx, .pptx)"
  homepage "https://github.com/iOfficeAI/OfficeCLI"
  url "https://github.com/iOfficeAI/OfficeCLI/archive/refs/tags/v1.0.169.tar.gz"
  sha256 "60019c2e421dc53fb2e5d7ec24791272847a0d04addc155be553d5b662eec874"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "1b2f630a051cf69fb096135d24ccca56836202f215437a6fa56c78d75ba6438f"
    sha256 cellar: :any, arm64_golden_gate: "98a007b12148255f79c1ea88104f60715e4741738255000531c477597fad972c"
    sha256 cellar: :any, arm64_tahoe:       "3bf1ba369371efdc3a3e1a6095bd031c7771a084ea41fbfc305bc41ad2c70f2d"
    sha256 cellar: :any, arm64_linux:       "93ab0b214c438b8b4dd9adf7fbe823118c945519f8dc09bd150368173af7343d"
    sha256 cellar: :any, x86_64_linux:      "1a8000609dfca16bf0dc4f68fdcd6158893cc22b50bc111fb36f8779d92e5230"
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
