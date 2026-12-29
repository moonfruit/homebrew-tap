class Gotools < Formula
  desc "Monorepo of small Go command-line utilities"
  homepage "https://github.com/moonfruit/gotools"
  url "https://github.com/moonfruit/gotools/archive/refs/tags/v1.2.1.tar.gz"
  sha256 "3d7ee23f1c7310bb341d45b529f7a1ed399b9b8d22cc6ea02889c94ecb123081"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 2
    manifest_sha256 "25b5c08599610a0e4d883ddc95c3e07d0ab340304c31c904cbfa6e624e0c5d41"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "72a249b86e619be0d59dfe066c87892db3d50e9a57d88967fb8ff1b180ecfc0b"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "72a249b86e619be0d59dfe066c87892db3d50e9a57d88967fb8ff1b180ecfc0b"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "d6789bdf1ff2f698101bb576eb21960380f07659719de309845148f65d53a6d6"
    sha256 cellar: :any,                 x86_64_linux:      "db8e14a50056d0de3d03dda598370810e4ad0a5a415f658b98281d473619118d"
  end

  depends_on "go" => :build

  def install
    Dir["cmd/*"].each do |dir|
      next unless File.directory?(dir)

      name = File.basename(dir)
      system "go", "build", *std_go_args(output: bin/name, ldflags: "-s -w"), "./#{dir}"
      generate_completions_from_executable(bin/name, shell_parameter_format: :cobra)
    end
  end

  test do
    input = "bob@example.com\nalice@1.1.1.1\nadmin@[::1]:22\n"
    expected = "alice@1.1.1.1\nadmin@[::1]:22\nbob@example.com\n"
    assert_equal expected, pipe_output(bin/"uhsort", input, 0)

    expected_count = "2\ta@h\n1\tb@h\n"
    assert_equal expected_count, pipe_output("#{bin}/uhsort -c", "a@h\na@h\nb@h\n", 0)
  end
end
