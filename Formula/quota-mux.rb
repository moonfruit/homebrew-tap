class QuotaMux < Formula
  desc "HTTP service aggregating subscription quotas for T3 Code"
  homepage "https://github.com/moonfruit/quota-mux"
  url "https://github.com/moonfruit/quota-mux/archive/refs/tags/v1.1.4.tar.gz"
  sha256 "5a00b5227a98a671c563f37db99528ecb5b9f240aa52738dfa7db70e6c6b0a40"
  license "MIT"
  head "https://github.com/moonfruit/quota-mux.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "7c19829766e184ce3c65e90ee69bd45954e4e85a5d54923e3828beb48e889152"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "d1484f562c6cf361a7412edab24f381c778e8c0c9e12f93a546a4d5bb2a5d2b1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "d1484f562c6cf361a7412edab24f381c778e8c0c9e12f93a546a4d5bb2a5d2b1"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "af3ce3e00553312dbbfb069f201f8ddfa04ae538fe8c6395b7a185496d4b5ab1"
    sha256 cellar: :any,                 x86_64_linux:      "f13f6ac5ee2f9ed5cf8a97578f673aaab6af9a9a830fa482066eaa241d9c5ec3"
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
