class CspellLsp < Formula
  desc "Language server for spell checking source code with CSpell"
  homepage "https://github.com/moonfruit/cspell-lsp"
  url "https://registry.npmjs.org/@moonfruit/cspell-lsp/-/cspell-lsp-10.7.1.tgz"
  sha256 "b747a5c79abaee1764662f133a78a92bf4bf29efb91e7d982e68aafd7abc074d"
  license "GPL-3.0-only"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "d8181fc5ef35b5f0d62ab66b46eaae5f0045370d36bf79575163bcf27136f1fe"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "d8b63e12546af935a7e454919bea5670f1008f24c8cf152047dbe962c51f2b96"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "d8b63e12546af935a7e454919bea5670f1008f24c8cf152047dbe962c51f2b96"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "3ab5a70af32ce7903d46b22dbf4dfb558547420f3a2f4f5afb2b3e623efc7b73"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "3ab5a70af32ce7903d46b22dbf4dfb558547420f3a2f4f5afb2b3e623efc7b73"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args

    libexec.glob("bin/*").each do |f|
      script_name = File.basename(f)
      (bin/script_name).write <<~BASH
        #!/usr/bin/env bash
        if command -v bun &>/dev/null; then
          exec bun --bun --no-install "#{libexec}/bin/#{script_name}" "$@"
        else
          exec "#{libexec}/bin/#{script_name}" "$@"
        fi
      BASH
    end
  end

  test do
    require "open3"

    Open3.popen2(bin/"cspell-lsp", "--stdio") do |stdin, stdout|
      stdout.timeout = 30
      send_message = lambda do |**message|
        json = { jsonrpc: "2.0", **message }.to_json
        stdin.write "Content-Length: #{json.bytesize}\r\n\r\n#{json}"
      end
      read_message = lambda do |expected|
        loop do
          length = stdout.readline("\r\n\r\n")[/^Content-Length: (\d+)/i, 1]
          message = JSON.parse(stdout.read(length.to_i))
          break message if (message["method"] || message["id"]) == expected

          send_message.call(id: message["id"], result: nil) if message["method"] == "client/registerCapability"
        end
      end

      send_message.call(id: 1, method: "initialize", params: { rootUri: "file://#{testpath}", capabilities: {} })
      provider = read_message.call(1).dig("result", "capabilities", "codeActionProvider")
      assert_includes provider["codeActionKinds"], "quickfix"
      send_message.call(method: "initialized", params: {})

      uri = "file://#{testpath}/test.js"
      document = { uri:, languageId: "javascript", version: 1, text: "// Hello world this is a speling error." }
      send_message.call(method: "textDocument/didOpen", params: { textDocument: document })
      diagnostics = read_message.call("textDocument/publishDiagnostics").dig("params", "diagnostics")
      assert_equal ["speling"], diagnostics.map { |d| d.dig("data", "text") }

      params = { textDocument: { uri: }, range: diagnostics.first["range"], context: { diagnostics: } }
      send_message.call(id: 2, method: "textDocument/codeAction", params:)
      actions = read_message.call(2).fetch("result")
      edits = actions.filter_map { |action| action.dig("edit", "changes", uri, 0, "newText") }
      assert_includes edits, "spelling"
    end
  end
end
