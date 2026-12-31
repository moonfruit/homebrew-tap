class Lmfpd < Formula
  desc "Detect language model fingerprints and collect reference samples"
  homepage "https://lm.ikale.io/"
  url "https://registry.npmjs.org/lmfpd/-/lmfpd-0.0.1798703524416.tgz"
  sha256 "99fc699b1f891019115532e61216f66a70384edc672be253135c2bc139194311"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "b0a6daba92221fb6d44ed1a77f2868cf1eceacac03542616a8259b9b736342dc"
    sha256 cellar: :any_skip_relocation, all: "b5e4a04a9384b320312269242719049a6509721e5b2e76f51d9b97332a571762"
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
