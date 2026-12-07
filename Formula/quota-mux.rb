class QuotaMux < Formula
  desc "HTTP service aggregating subscription quotas for T3 Code"
  homepage "https://github.com/moonfruit/quota-mux"
  url "https://github.com/moonfruit/quota-mux/archive/refs/tags/v1.1.2.tar.gz"
  sha256 "c55adfb71839101f51bf798aea4ca4f7ca34b92176239246a04bf9eb8ecedc67"
  license "MIT"
  head "https://github.com/moonfruit/quota-mux.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "aea5793dde6ca5e249493ac007bdbb17f26d3f473fe1df8103efb0b767022ea6"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "b53effe51a5040b34e4a93efcb176f8c2b2ab9f66053771e7d04303128607c43"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "b53effe51a5040b34e4a93efcb176f8c2b2ab9f66053771e7d04303128607c43"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "2ee97fbe11f9c0654a9f8cce15625d6abb421e8889d7a4188b98a07d99f436c3"
    sha256 cellar: :any,                 x86_64_linux:      "794bf2b6b334299d519d5c12f91fb39c8a556a85cc7029516c8eb856999b2dca"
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
