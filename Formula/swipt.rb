class Swipt < Formula
  desc "CLI and MCP server for mobile device automation"
  homepage "https://swipt.io/"
  url "https://registry.npmjs.org/@swipt/cli/0.1.0-nightly.132", using: :nounzip
  version "0.1.0-nightly.132"
  sha256 "4ae1ac03ba681ed21cb4b9c8ac9b8d3c6f8fa1e233ce65fbeab147d4d6b4eb32"
  license "GPL-3.0-or-later"

  livecheck do
    url "https://registry.npmjs.org/@swipt/cli/latest"
    strategy :json do |json|
      json.fetch("version")
    end
  end

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "30d2ac96131c15674c83893cd5e1329c6271d084080357bd7d1fcc38786e55c7"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "feb6276ce82cf4e2772711db52353482c6f25b08cf1974450f1312669ad98d71"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "596d0c7a4bc34d2c0f69655e999ee410504d8ea5c8b9afd078f37b635fdccd01"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "4f6ed4179e36e66e53215e7f69cadfd65b0163d9b0cc0f4996d4a4fdb278c925"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "b3b05ce10d4eab37df980689856b7cde45ca874be74528eb73412dc4952d21c4"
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
