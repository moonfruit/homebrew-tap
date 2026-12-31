class LzcCli < Formula
  desc "Client for Lazycat hardware"
  homepage "https://www.npmjs.com/package/@lazycatcloud/lzc-cli"
  url "https://registry.npmjs.org/@lazycatcloud/lzc-cli/-/lzc-cli-2.0.13.tgz"
  sha256 "028abc855545301e1ddbb749e4ee295dc9c684c462974d5f7b00c5f45c15b136"
  license "ISC"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 3
    manifest_sha256 "6efa0feeae34aea5e921a3af8edbdc30e764f3416aafcf766894be8e17c48598"
    sha256 cellar: :any, arm64_golden_gate: "5032b97a26ea5588752135a9f4249dc4594a649d7f3ab493ba4d4965cf0d6268"
    sha256 cellar: :any, arm64_tahoe:       "5032b97a26ea5588752135a9f4249dc4594a649d7f3ab493ba4d4965cf0d6268"
    sha256 cellar: :any, arm64_linux:       "fd15ad84d5335a6e0884e5721cee14f28885f10dcf3d46a193d118ac1afe93e6"
    sha256 cellar: :any, x86_64_linux:      "6b7bbc62a7eedbc55b8c0039f7ce3a604bccb81dce9c21c86954373ed8160be5"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args

    cpu = Hardware::CPU.arm? ? "arm64" : "x64"
    os  = OS.mac? ? "darwin" : "linux"

    Dir[libexec/"**/dprint-node.*.node"].each do |f|
      name = File.basename(f)
      rm(f) if name.exclude?("#{os}-#{cpu}") || name.include?("-musl")
    end

    Dir[libexec/"**/prebuilds/*"].each do |d|
      rm_r(d) if File.directory?(d) && File.basename(d) != "#{os}-#{cpu}"
    end

    rm Dir[libexec/"**/_lpk/busybox-*"] if Hardware::CPU.arm?

    bin.install_symlink Dir["#{libexec}/bin/*"]

    generate_completions_from_executable(bin/"lzc-cli", "completion", shells: [:bash, :zsh])
  end

  test do
    assert_match "lzc-cli #{version}", shell_output("#{bin}/lzc-cli --version")
  end
end
