class Lmfpd < Formula
  desc "Detect language model fingerprints and collect reference samples"
  homepage "https://lm.ikale.io/"
  url "https://registry.npmjs.org/lmfpd/-/lmfpd-0.0.1798611342410.tgz"
  sha256 "cc9cc8da53cec1f16644e86a83e4abbee5d9b337867c942d5a56f6f2f7c52f26"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "17523dadcfa5715d622c0c02bc95ffd96252cd120a9f146dae285e1559330483"
    sha256 cellar: :any_skip_relocation, all: "8f3b8e8c65c804a16b13ed05c7ef699c82e750e3fdd33846f086a492ccb9348a"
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
    numbers = (1..150).flat_map { |n| [n, n + 150] }
    (testpath/"sample.json").write [{ text: numbers.join(" "), expected_count: numbers.length }].to_json
    report = JSON.parse(shell_output("#{bin}/fpd --input sample.json --json"))
    assert_equal 1, report["scored_rounds"]
    refute_empty report.dig("analysis", "results")
  end
end
