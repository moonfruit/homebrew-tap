class QuotaMux < Formula
  desc "HTTP service aggregating subscription quotas for T3 Code"
  homepage "https://github.com/moonfruit/quota-mux"
  url "https://github.com/moonfruit/quota-mux/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "efb3395247c40ccbaa0fce0a49e8eb02ba1c407abc8f14d4942689bf51d43ead"
  license "MIT"
  head "https://github.com/moonfruit/quota-mux.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "02f293416fa0967876df2435a79ef15e8c2e419cc139e0e352e3b7fb7e9bdf48"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "609f17c6e0b221cc6f36a2a27be084afcd45c6b5e4e2c2d85afe9ecd11536d11"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "609f17c6e0b221cc6f36a2a27be084afcd45c6b5e4e2c2d85afe9ecd11536d11"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "4751ed0d123d20119fde768627c2f06bc9136b70e94270f7e5d8169301080287"
    sha256 cellar: :any,                 x86_64_linux:      "3c92a18acc2a5c0c2373c4b50af506f0c0fb7b361763385fbef5e2ee7311816b"
  end

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "./cmd/quota-mux"
    pkgetc.install "config.example.json" => "config.json"
  end

  def caveats
    <<~EOS
      An example configuration has been installed to:
        #{etc}/quota-mux/config.json

      Edit it to enable your quota sources and add any API keys.
      If you store credentials in the config file, restrict its permissions:
        chmod 600 #{etc}/quota-mux/config.json
    EOS
  end

  service do
    run [opt_bin/"quota-mux", "--config", etc/"quota-mux/config.json"]
    keep_alive true
    log_path var/"log/quota-mux.log"
    error_log_path var/"log/quota-mux.log"
    environment_variables PATH: std_service_path_env
  end

  test do
    port = free_port
    (testpath/"config.json").write <<~JSON
      {
        "listen": "127.0.0.1:#{port}",
        "cache_file": "",
        "sources": []
      }
    JSON

    pid = spawn bin/"quota-mux", "--config", testpath/"config.json"
    begin
      health = shell_output(
        "curl --noproxy '*' --retry 5 --retry-delay 1 --retry-connrefused -fsS http://127.0.0.1:#{port}/healthz",
      )
      assert_equal({ "status" => "ok" }, JSON.parse(health))

      usage = shell_output("curl --noproxy '*' -fsS http://127.0.0.1:#{port}/v1/usage")
      assert_equal({ "version" => 1, "accounts" => [] }, JSON.parse(usage))
    ensure
      Process.kill("TERM", pid)
      Process.wait(pid)
    end
  end
end
