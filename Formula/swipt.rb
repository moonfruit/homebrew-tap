class Swipt < Formula
  desc "CLI and MCP server for mobile device automation"
  homepage "https://swipt.io/"
  url "https://registry.npmjs.org/@swipt/cli/0.1.0-nightly.135", using: :nounzip
  version "0.1.0-nightly.135"
  sha256 "a1e9c9ff43af6b382be7dca35b63124d312c7581811ebeca502c8ed688ad1f8c"
  license "GPL-3.0-or-later"

  livecheck do
    url "https://registry.npmjs.org/@swipt/cli/latest"
    strategy :json do |json|
      json.fetch("version")
    end
  end

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 1
    manifest_sha256 "8021098ded4d5ebf7f2d83b93293020efc79cffa53efba8be549f0a8d0e50376"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "0dc38f2c08f8b9f0216f9a6daf3798919fadb5739a4b31e2d40132e8bda88240"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "bbcec74da6e2bc442a371e330ddaa92f98d511c884bd30bcbbc718f5bb0263c5"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "4dc8f17cbb29e78dcfc7cfc429052e84442b6b71d715d8429912e9f7f2625bcb"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "aaca0d6b51c3524cddff17072e956d956e59a329922fba18a0ae198af29b6779"
  end

  depends_on "go" => :build

  on_linux do
    depends_on "lld" => :build
    depends_on "llvm" => :build
    depends_on "xz" => :build
  end

  allow_network_access! :build

  def install
    metadata = JSON.parse((buildpath/version.to_s).read)
    revision = metadata.fetch("gitHead")
    odie "Unexpected npm package" if metadata.values_at("name", "version") != ["@swipt/cli", version.to_s]
    odie "Invalid npm gitHead" unless /\A[0-9a-f]{40}\z/.match?(revision)

    system "git", "init"
    system "git", "remote", "add", "origin", "https://github.com/swipt-automation/swipt.git"
    system "git", "fetch", "--depth=1", "origin", revision
    system "git", "checkout", "--detach", revision
    system "git", "submodule", "update", "--init", "--depth=1", "--", "Swipt/Resources/DeveloperDiskImage"

    # The nightly publisher stamps this manifest after checkout. The CLI embeds it.
    inreplace "cli/package.json", /"version": "[^"]+"/, %Q("version": "#{version}")
    # Enable Cobra's completion command for the host CLI.
    inreplace "internal/cli/cli.go", "DisableDefaultCmd: true", "DisableDefaultCmd: false"

    ENV["LLVM_PREFIX"] = formula_opt_prefix("llvm") if OS.linux?
    system "go", "run", "./internal/cmd/build_driver"

    driver_dir = Dir["build/driver/*"].fetch(0)
    libexec.install "#{driver_dir}/swipt", "#{driver_dir}/swipt-driver"
    disk_image = libexec/"node_modules/@swipt/developer-disk-image"
    disk_image.install buildpath.glob("Swipt/Resources/DeveloperDiskImage/*")
    bin.install_symlink libexec/"swipt"
    generate_completions_from_executable(bin/"swipt", shell_parameter_format: :cobra)
  end

  test do
    assert_path_exists libexec/"node_modules/@swipt/developer-disk-image/BuildManifest.plist"
    assert_match version.to_s, shell_output("#{bin}/swipt version")
    assert_match "#compdef swipt", shell_output("#{bin}/swipt completion zsh")
    assert_match "MCP", shell_output("#{bin}/swipt driver --help")
    assert_match "--disk-image", shell_output("#{libexec}/swipt-driver --help")
  end
end
