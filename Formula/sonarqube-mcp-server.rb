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
    manifest_sha256 "dd5d5cedb35f2478d0bd86cca5bd7395e8d0251bc1989954ff2f0d1961add9d6"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "9746068ea670195e58c3f9852fb0e55e03df9b24fb526b90cd2e78ebbe88abe7"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "9746068ea670195e58c3f9852fb0e55e03df9b24fb526b90cd2e78ebbe88abe7"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "66a35c833d91a006a812b7f9553af381f928f16046807f9c464e8c5ab8a61bb3"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "66a35c833d91a006a812b7f9553af381f928f16046807f9c464e8c5ab8a61bb3"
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
