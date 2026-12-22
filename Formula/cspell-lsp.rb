class CspellLsp < Formula
  desc "Language server for spell checking source code with CSpell"
  homepage "https://github.com/moonfruit/cspell-lsp"
  url "https://registry.npmjs.org/@moonfruit/cspell-lsp/-/cspell-lsp-10.7.0.tgz"
  sha256 "6679ff5deefb622f892e6c8746b2c7bbe41a975b362967b2cc7aee241fcdacb9"
  license "GPL-3.0-only"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "b6892519affc2ef06132c3f86848976097f69ebff686b1e78658a5b16406d39f"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "3c3abadbde580cfc330063f31e54f5c54e4af868ba3b3fbb8350c9aae3142dcb"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "3c3abadbde580cfc330063f31e54f5c54e4af868ba3b3fbb8350c9aae3142dcb"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "8b6139a3b32e778f9e122264a513248685e35f46a61c2f691b444e35a21144a2"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "8b6139a3b32e778f9e122264a513248685e35f46a61c2f691b444e35a21144a2"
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
