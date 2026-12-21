class MarksmanBundled < Formula
  desc "Language Server Protocol for Markdown"
  homepage "https://github.com/artempyanykh/marksman"
  url "https://github.com/artempyanykh/marksman/archive/refs/tags/2026-12-18.tar.gz"
  sha256 "234d1fff8744a552c91bd1de3f4bb7ed06fb01af7e5396e5531e6aae71210c83"
  license "MIT"
  head "https://github.com/artempyanykh/marksman.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "9be0695ac9e480758c20d2237dad707bef1ff6a1182c6b84200d41ac4562ccbc"
    sha256 cellar: :any, arm64_golden_gate: "90b33db2870e3d47f520328c07e8febd92df2c97bcf082e34fd767feaa143fb6"
    sha256 cellar: :any, arm64_tahoe:       "b69b17b8f528b627f8365e2cccffbc7d1998e8565bf0c624f5cc92e445b92216"
    sha256 cellar: :any, arm64_linux:       "4511380aa9ad3a6416cdd7bb4adb30b9e68bb40980ad8bc861985669388372b3"
    sha256 cellar: :any, x86_64_linux:      "fb8aba90a383c6528608dd5e066f592e710ae12e0c92fbbbb3241b96ec6a4566"
  end

  depends_on "dotnet@10" => :build
  depends_on "brotli"

  on_linux do
    depends_on "icu4c@79"
    depends_on "libunwind"
    depends_on "openssl@4"
    depends_on "zlib-ng-compat"
  end

  conflicts_with "marksman", because: "both install a `marksman` binary"

  deny_network_access!

  def fetch
    system "dotnet", "restore", "Marksman/Marksman.fsproj", "--use-current-runtime", "-p:PublishTrimmed=true"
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
      -p:PublishTrimmed=true
      -p:TrimMode=partial
      -p:DebugType=embedded
      -p:EnableCompressionInSingleFile=true
    ]
    args << "-p:VersionString=#{version}" if build.stable?

    system "dotnet", "publish", "Marksman/Marksman.fsproj", *args
    bin.install_symlink libexec/"marksman"
  end

  test do
    require "open3"

    json = <<~JSON
      {
        "jsonrpc": "2.0",
        "id": 1,
        "method": "initialize",
        "params": {
          "rootUri": null,
          "capabilities": {}
        }
      }
    JSON

    ENV["DOTNET_SYSTEM_GLOBALIZATION_INVARIANT"] = "1"

    Open3.popen3(bin/"marksman", "server") do |stdin, stdout|
      stdin.write "Content-Length: #{json.size}\r\n\r\n#{json}"

      length = stdout.readline("\r\n\r\n")[/^Content-Length: (\d+)/i, 1]
      assert_kind_of Hash, JSON.parse(stdout.read(length.to_i)).dig("result", "capabilities")
    end
  end
end
