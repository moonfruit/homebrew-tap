class LzcCli < Formula
  desc "Client for Lazycat hardware"
  homepage "https://www.npmjs.com/package/@lazycatcloud/lzc-cli"
  url "https://registry.npmjs.org/@lazycatcloud/lzc-cli/-/lzc-cli-2.0.13.tgz"
  sha256 "028abc855545301e1ddbb749e4ee295dc9c684c462974d5f7b00c5f45c15b136"
  license "ISC"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "7dd965015eb150fc304f84d9bed4a545888d8ba6de113165e6b3b1e0f2fd2fa0"
    sha256 cellar: :any, arm64_golden_gate: "fa514b2dddbf1cb6b5e3d4a24fe284e8bd8382914e24ce0fa29d4ff9326cd2d6"
    sha256 cellar: :any, arm64_tahoe:       "fa514b2dddbf1cb6b5e3d4a24fe284e8bd8382914e24ce0fa29d4ff9326cd2d6"
    sha256 cellar: :any, arm64_linux:       "656b97f7c3632716cd519dd5fd9720e4b917da26f77f3ee44c2936415a566640"
    sha256 cellar: :any, x86_64_linux:      "41dc214fa8a7c2432339ac8d1b05f310fde1d464ec99e468c9bd438cb6a50b67"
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
