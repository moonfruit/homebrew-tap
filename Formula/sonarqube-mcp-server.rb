class SonarqubeMcpServer < Formula
  desc "Code quality and security tools for AI agents via SonarQube"
  homepage "https://github.com/SonarSource/sonarqube-mcp-server"
  url "https://github.com/SonarSource/sonarqube-mcp-server/archive/refs/tags/1.35.0.6306.tar.gz"
  sha256 "bf31f1bf22e8c6e9c4ea9bb0ef54f818bd06cbc02d2dd82ccc659641858445bc"
  license :cannot_represent # Sonar Source-Available License v1.0

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "41817f4edd481461610920f730cc382e293bca64b4e1316558d6046d1376f711"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "e732d6dfb284368978e60137d91f7f461dcbbe834bd622944fc4677e1631105d"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "e732d6dfb284368978e60137d91f7f461dcbbe834bd622944fc4677e1631105d"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "4327e2e826c588c30168cbc8931b5125429868d7081c64a94f73f32984591e86"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "4327e2e826c588c30168cbc8931b5125429868d7081c64a94f73f32984591e86"
  end

  depends_on "gradle" => :build
  depends_on "openjdk"

  def install
    ENV.delete "CI" # Upstream requires private Artifactory credentials when CI is set.
    ENV["JAVA_HOME"] = Language::Java.java_home
    java_major = Formula["openjdk"].version.major
    inreplace "build.gradle.kts", "JavaLanguageVersion.of(21)", "JavaLanguageVersion.of(#{java_major})"
    system "gradle", "--no-daemon", "--no-build-cache", "-Pversion=#{version}", "jar"
    libexec.install "build/libs/sonarqube-mcp-server-#{version}.jar" => "sonarqube-mcp-server.jar"
    bin.write_jar_script libexec/"sonarqube-mcp-server.jar", "sonarqube-mcp-server",
                         '-DSTORAGE_PATH="${STORAGE_PATH:-$HOME/.sonarqube-mcp-server}"'
  end

  def caveats
    <<~EOS
      For stdio transport, set SONARQUBE_TOKEN and either SONARQUBE_URL
      (SonarQube Server) or SONARQUBE_ORG (SonarQube Cloud) in your MCP client.
      Use #{opt_bin}/sonarqube-mcp-server as the command.

      Storage defaults to ~/.sonarqube-mcp-server; override with STORAGE_PATH.
    EOS
  end

  test do
    ENV["STORAGE_PATH"] = testpath/"storage"
    ENV["TELEMETRY_DISABLED"] = "true"
    ENV["SONARQUBE_URL"] = "http://127.0.0.1:9000"
    ENV.delete "SONARQUBE_TOKEN"
    ENV.delete "SONARQUBE_TRANSPORT"

    request = {
      jsonrpc: "2.0", id: 1, method: "initialize",
      params: {
        protocolVersion: "2025-03-26", capabilities: {},
        clientInfo: { name: "homebrew", version: "1.0" }
      }
    }
    response = JSON.parse(pipe_output(bin/"sonarqube-mcp-server", "#{request.to_json}\n", 1))
    assert_equal 1, response["id"]
    assert_match "SONARQUBE_TOKEN environment variable or property must be set", response.dig("error", "message")
  end
end
