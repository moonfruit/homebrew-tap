class Lmfpd < Formula
  desc "Detect language model fingerprints and collect reference samples"
  homepage "https://lm.ikale.io/"
  url "https://registry.npmjs.org/lmfpd/-/lmfpd-0.0.1798703524416.tgz"
  sha256 "99fc699b1f891019115532e61216f66a70384edc672be253135c2bc139194311"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "45a23da8c3ca4213cd09eeb4534bd0a5c3adc08f8959cfca41fa1d8b46ca1d61"
    sha256 cellar: :any_skip_relocation, all: "627cec9c76e8c2874cbffc847498be8d5ee00e9a4f25986077c490e1e8dec0e8"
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
