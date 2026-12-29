class MarksmanBundled < Formula
  desc "Language Server Protocol for Markdown"
  homepage "https://github.com/artempyanykh/marksman"
  url "https://github.com/artempyanykh/marksman/archive/refs/tags/2026-12-18.tar.gz"
  sha256 "234d1fff8744a552c91bd1de3f4bb7ed06fb01af7e5396e5531e6aae71210c83"
  license "MIT"
  head "https://github.com/artempyanykh/marksman.git", branch: "main"

  bottle do
    rebuild 1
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
