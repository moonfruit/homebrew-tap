class Seqcli < Formula
  desc "Seq command-line client"
  homepage "https://datalust.co/seq"
  url "https://github.com/datalust/seqcli/archive/refs/tags/v2026.2.02708.tar.gz"
  sha256 "d926385c1f8d938cc79067fe1e99e1903a5be64706baaf6fff1aaa3fdc344ac7"
  license "Apache-2.0"
  revision 1

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "b7546facd756f25b157dbfb66fadc324b7239acce5670c363b9259f2470a810d"
    sha256 cellar: :any, arm64_golden_gate: "195a2a34c55e7c52bab8c79ff3b1b9ee273f4b34248731236a6e9e41aa672ace"
    sha256 cellar: :any, arm64_tahoe:       "6bd9db1a758a90a0d3266c862c7567c8cfc3a94f964c9163e23811b07abd68a9"
    sha256 cellar: :any, arm64_linux:       "c41e0ee770249ba480dc5b3577f039ea45c537211cbb17c8532fa5c3ee144cc5"
    sha256 cellar: :any, x86_64_linux:      "e3cb68432097e6a12343e9d7ee14cf70a7de80661165e31650a41820e340d631"
  end

  depends_on "dotnet@10" => :build
  depends_on "brotli"

  on_linux do
    depends_on "icu4c@79"
    depends_on "libunwind"
    depends_on "openssl@4"
    depends_on "zlib-ng-compat"
  end

  deny_network_access!

  def fetch
    # Clear the project's runtime list to avoid downloading packs for other platforms.
    system "dotnet", "restore", "src/SeqCli/SeqCli.csproj", "--use-current-runtime",
           "-p:RuntimeIdentifiers=", "-p:PublishSingleFile=true"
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
      -p:PublishSingleFile=true
      -p:DebugType=embedded
      -p:EnableCompressionInSingleFile=true
      -p:Version=#{version}
    ]
    system "dotnet", "publish", "src/SeqCli/SeqCli.csproj", *args
    bin.install_symlink libexec/"seqcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/seqcli version")

    event = '{"@t":"2026-01-02T00:00:00Z","@mt":"Hello, {Name}!","Name":"Homebrew"}'
    assert_match "Hello, Homebrew!", pipe_output("#{bin}/seqcli print", event, 0)

    system bin/"seqcli", "skills", "install"
    assert_path_exists testpath/".agents/skills/seq-search-and-query/SKILL.md"
  end
end
