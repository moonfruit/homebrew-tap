class Cuttle < Formula
  desc "Self-hosted LLM gateway with an embedded admin console"
  homepage "https://github.com/ginuerzh/cuttle"
  url "https://github.com/ginuerzh/cuttle/archive/refs/tags/v0.7.1.tar.gz"
  sha256 "41bc7e8e93a1b831452ecc2dcca9e409d6079a19fdecb62b19061934ecb6b6ac"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "57126a49443437317ac18e08736e015f00ffde1c2e74f5a0b80b387bf8abe2b9"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "71dce1b5c8f4e18bd16651ae9e390a6bacfcdcabd41e6efcf78dfde97c5ecd6a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "71dce1b5c8f4e18bd16651ae9e390a6bacfcdcabd41e6efcf78dfde97c5ecd6a"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "6140b18cef74b7bd4875e8823c52808fe351b60682d2590ee9dbbd55f95dbf44"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "1497471e187cc033247453d464a749c6deef1b843fa1ef9408557df3239191cb"
  end

  depends_on "go" => :build
  depends_on "node" => :build

  allow_network_access! :test

  def fetch
    system "go", "mod", "download"
    cd "web" do
      system "npm", "ci", *std_npm_args(prefix: false)
    end
  end

  def install
    cd "web" do
      system "npm", "run", "build"
    end

    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-X github.com/ginuerzh/cuttle/internal/version.Version=v#{version}")
    pkgshare.install "example.yaml"
  end

  post_install_steps do
    # The first service start writes the generated admin password to stderr.
    mkdir_p "log/cuttle", base: :var
    set_permissions "log/cuttle", "0700", base: :var, recursive: false
  end

  def caveats
    <<~EOS
      Open the admin console at http://127.0.0.1:8788.
      On first launch, `cuttle serve` prints the generated password to stderr.
      With `brew services`, look in #{var}/log/cuttle/cuttle.log instead.
    EOS
  end

  service do
    run [opt_bin/"cuttle", "serve"]
    keep_alive true
    environment_variables CUTTLE_LISTEN: "127.0.0.1:8787"
    log_path var/"log/cuttle/cuttle.log"
    error_log_path var/"log/cuttle/cuttle.log"
  end

  test do
    assert_match "cuttle v#{version}", shell_output("#{bin}/cuttle version")

    ENV["CUTTLE_DATA"] = testpath.to_s
    admin = "127.0.0.1:#{free_port}"
    password_hash = pipe_output("#{bin}/cuttle hash-password", "homebrew-test", 0).strip
    (testpath/"cuttle.yaml").write <<~YAML
      gateway:
        listen: "127.0.0.1:0"
      admin:
        listen: "#{admin}"
        passwordHash: "#{password_hash}"
    YAML

    with_test_process(bin/"cuttle", "serve") do
      health = shell_output("curl --noproxy '*' -fsS --retry 5 --retry-connrefused http://#{admin}/api/health")
      assert_equal true, JSON.parse(health).fetch("ok")
      assert_match "<title>Cuttle</title>", shell_output("curl --noproxy '*' -fsS http://#{admin}/")
    end
  end
end
