class Swipt < Formula
  desc "CLI and MCP server for mobile device automation"
  homepage "https://swipt.io/"
  url "https://registry.npmjs.org/@swipt/cli/0.1.0-nightly.136", using: :nounzip
  version "0.1.0-nightly.136"
  sha256 "273468d36f7cbebaedca7a5240ad6714b632dbdb3cb196ec97d2c1496dd8c35b"
  license "GPL-3.0-or-later"

  livecheck do
    url "https://registry.npmjs.org/@swipt/cli/latest"
    strategy :json do |json|
      json.fetch("version")
    end
  end

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "8134fc3748ce436da874a0cdb7443fcb0fb8d7add992cb5d7da9895a069b37de"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "f5b555ceb49de7ae622e4d4e765bd6e04246979928cd631418f8e5939793ab9b"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "b8df8a2be8481d4a784552dfed861c8c4da03f5a5b4a158a7823ef1343b683e6"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "5194a1fa09a954c989afc3a307e2f66deac620d5f6424a49c669faa57de4b08d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "daf4686f7a283a1bb0c7bce2cdc83aa40e086ea4895bce639ce7fae931a50f63"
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
