class Ccstatusline < Formula
  desc "Status line formatter for Claude Code"
  homepage "https://github.com/sirmalloc/ccstatusline"
  url "https://registry.npmjs.org/ccstatusline/-/ccstatusline-2.2.34.tgz"
  sha256 "4052d19f8703777e0ad354f17a31ba7466b88fcb9bf2c992965aa7e34d5fdf81"
  license "MIT"
  revision 1

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "44be576ea24683ee2db50974f4abb359064e1c21460bc4e78a59357d078ac38b"
    sha256 cellar: :any_skip_relocation, all: "2eecfa54f496c174d67f9ad87da9257c21d7964f69ca632ffcf497286349eaa4"
  end

  depends_on "node"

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
    input = <<~JSON
      {"model":{"display_name":"TestModel"},"workspace":{"current_dir":"#{testpath}"}}
    JSON
    assert_match "TestModel", pipe_output(bin/"ccstatusline", input, 0)
  end
end
