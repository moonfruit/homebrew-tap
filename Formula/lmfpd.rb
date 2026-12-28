class Lmfpd < Formula
  desc "Detect language model fingerprints and collect reference samples"
  homepage "https://lm.ikale.io/"
  url "https://registry.npmjs.org/lmfpd/-/lmfpd-0.0.1798362307477.tgz"
  sha256 "8cbb5dd085109f12859bdd77efda7fa76123ac0461405829d4b14e6cad257cc4"
  license "MIT"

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
