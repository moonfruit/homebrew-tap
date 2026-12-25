class QuotaMux < Formula
  desc "HTTP service aggregating subscription quotas for T3 Code"
  homepage "https://github.com/moonfruit/quota-mux"
  url "https://github.com/moonfruit/quota-mux/archive/refs/tags/v1.2.2.tar.gz"
  sha256 "42c5c6b8bc2a2bb16a077f338fdaf824d64ee1a9b669ef8ac616b4f91968ebce"
  license "MIT"
  head "https://github.com/moonfruit/quota-mux.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "a18fd57ff82f62e7a348b81fc278051e93065a5377682a42a4c357c330507df3"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "60c321b244d9d5a97ba735ce6988333bf9819786b5e27f3ada694777dc9bf6b5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "60c321b244d9d5a97ba735ce6988333bf9819786b5e27f3ada694777dc9bf6b5"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "0e41077b554046d944bf93fcb89c260d5a2b715d8b20ff81ec6d437d24ca14d8"
    sha256 cellar: :any,                 x86_64_linux:      "31a0f11ff62c74a8bb7ec01a6b0bb423881723c877277163f0c831f5e0c1a6b3"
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
