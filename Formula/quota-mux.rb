class QuotaMux < Formula
  desc "HTTP service aggregating subscription quotas for T3 Code"
  homepage "https://github.com/moonfruit/quota-mux"
  url "https://github.com/moonfruit/quota-mux/archive/refs/tags/v1.1.2.tar.gz"
  sha256 "c55adfb71839101f51bf798aea4ca4f7ca34b92176239246a04bf9eb8ecedc67"
  license "MIT"
  head "https://github.com/moonfruit/quota-mux.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "8b83a3973bd2bc2322c97bc1215e5756ccc6f9766edb77246869a412b17fcc9b"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "0cc3bf3acfc1513ce3311908320bd14dfa0c0145fe34e15ae16f130a16151d10"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "0cc3bf3acfc1513ce3311908320bd14dfa0c0145fe34e15ae16f130a16151d10"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "b0aa90926540e0bb7b7a6412da72de7c6621ed5d7cdc170bd12d696883d3be67"
    sha256 cellar: :any,                 x86_64_linux:      "8e0a0b2434860acaea4836fac4fb5b4c087b88c2237245d44a6e40ae4774e812"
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
