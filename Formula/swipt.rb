class Swipt < Formula
  desc "CLI and MCP server for mobile device automation"
  homepage "https://swipt.io/"
  url "https://registry.npmjs.org/@swipt/cli/0.1.0-nightly.143", using: :nounzip
  version "0.1.0-nightly.143"
  sha256 "6a87666a8a78d760ced056c90e131c5df3344179612c53b7b5abe8b2a11fec5f"
  license "GPL-3.0-or-later"

  livecheck do
    url "https://registry.npmjs.org/@swipt/cli/latest"
    strategy :json do |json|
      json.fetch("version")
    end
  end

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "4ede9518d4e90d378bac8ae861904e088e44cf889d9bd7eb77f316137c0653c2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "456fbdae6878cfeee02a4e3d2ecf0ccbd77b68986eb76b488d486edebe9c933f"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "2dca42b41f9cdfd53e4af764ae080b018dcb75eeac82b73e55656cc59e3b2b8d"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "4c1a3c5b33b73c1a1253d21e92db62a63fe9954d4bb140a7fb89b87cd81a5f3f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "c4beb29b28bdeb636f07852075828621dc0da195af4b9eb1114d7c941aae1d15"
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
