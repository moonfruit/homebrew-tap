class QuotaMux < Formula
  desc "HTTP service aggregating subscription quotas for T3 Code"
  homepage "https://github.com/moonfruit/quota-mux"
  url "https://github.com/moonfruit/quota-mux/archive/refs/tags/v1.2.1.tar.gz"
  sha256 "bb0c28d6cee449986349fbab5bdb4ea1497c983ac9dad250a76562d48561bf5e"
  license "MIT"
  head "https://github.com/moonfruit/quota-mux.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "9b7077e7a0397cec82c9856ef1199a246b595b6bc11c1b0f2b90eaebbed07703"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "d9c4da9cefaa816846d7770d9d2551cf96d41a7e616722a562ad64c4afc237a0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "d9c4da9cefaa816846d7770d9d2551cf96d41a7e616722a562ad64c4afc237a0"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "bdb62de4288dc284ffadd2c55a10985fdd12d758b27f8aae797a279615af4296"
    sha256 cellar: :any,                 x86_64_linux:      "e4e5174ca2ab7e9b40284e5ef1a2842ecf151723b921ceb8a85fc74d0ca3747b"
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
