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
    manifest_sha256 "efeda6032ef2997769557242fe21853097e49a1787c593cf9bcdd9c28fa93c43"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "9240f647d835fcd7492c94577fb9f4e2c6747809bca2eeebb1b12039f9f12252"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "b3d26e2c77b06904c44db2b5447dba47a045fd0ed44d562ce7946973652e7567"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "647a19a90710c2f88e397fa33d3f1832c22030ba983f56d7f62adfe16ac5048a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "2000a998122540b3e5b5085025b9055da405db8fff69ff00abb1fd67e3d9d45d"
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
