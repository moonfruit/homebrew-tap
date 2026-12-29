class ZaiMcpServer < Formula
  desc "MCP server for Z.AI image and video analysis"
  homepage "https://docs.z.ai/"
  url "https://registry.npmjs.org/@z_ai/mcp-server/-/mcp-server-0.1.6.tgz"
  sha256 "6cf67aedbd9f5ba50140cbf5d2b0ae2dae1117ec4b1540cf63eefdbee5401c52"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 1
    manifest_sha256 "99120a386f0882c1aecb36062f0d647dae5be4d0680534acf03732d10e86b373"
    sha256 cellar: :any_skip_relocation, all: "c5ed2dd37f7afe05605be1e959a0f18edc219065a9a369ecaaef7e1173d1b4bc"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    ENV["Z_AI_API_KEY"] = "test"
    request = {
      jsonrpc: "2.0", id: 1, method: "initialize",
      params: {
        protocolVersion: "2025-03-26", capabilities: {},
        clientInfo: { name: "homebrew", version: "1.0" }
      }
    }
    response = JSON.parse(pipe_output(bin/"zai-mcp-server", "#{request.to_json}\n"))
    assert_equal "zai-mcp-server", response.dig("result", "serverInfo", "name")
  end
end
