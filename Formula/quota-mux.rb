class QuotaMux < Formula
  desc "HTTP service aggregating subscription quotas for T3 Code"
  homepage "https://github.com/moonfruit/quota-mux"
  url "https://github.com/moonfruit/quota-mux/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "efb3395247c40ccbaa0fce0a49e8eb02ba1c407abc8f14d4942689bf51d43ead"
  license "MIT"
  head "https://github.com/moonfruit/quota-mux.git", branch: "main"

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
