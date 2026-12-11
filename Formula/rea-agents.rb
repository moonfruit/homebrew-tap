class ReaAgents < Formula
  desc "Reverse engineer anything from your terminal or agent via CLI and MCP"
  homepage "https://github.com/morluto/rea"
  url "https://registry.npmjs.org/rea-agents/-/rea-agents-7.1.0.tgz"
  sha256 "a5df17c007fd6a85072a368c9b944f57699185909cdeee690d0ba274cbebf439"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "a525114b24d99e5d86ce8abb96693c53651920aa1028636d345c76b52c2ecaa3"
    sha256 cellar: :any,                 arm64_golden_gate: "979c15d493033c6b37f785efdbbdbeb29c92be90e3034354a68a11a4b28d0484"
    sha256 cellar: :any,                 arm64_tahoe:       "979c15d493033c6b37f785efdbbdbeb29c92be90e3034354a68a11a4b28d0484"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "944d3d7901b2bd7836f209d4805c9438898c2927c6c39610acce423bd204fb24"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "fd98fc69c8aaeb1656b4b7b14850bd50abd16d78cf35059d6c702984ef7fbfd5"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")

    # Remove prebuilt binaries for unsupported platforms
    rm_r libexec/"lib/node_modules/rea-agents/native/windows"

    # frida's mocha test fixtures ship non-native unixvictim binaries
    rm_r libexec/"lib/node_modules/rea-agents/node_modules/frida/test"

    # The npm tarball bundles node-pty binaries for every supported platform.
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "x64"
    libexec.glob("lib/node_modules/rea-agents/node_modules/@lydell/node-pty-*").each do |platform|
      rm_r platform if platform.basename.to_s != "node-pty-#{os}-#{arch}"
    end

    # LZMA bundles platform packages in both top-level and nested node_modules.
    lzma_platform = OS.mac? ? "darwin-#{arch}" : "linux-#{arch}-gnu"
    libexec.glob("lib/node_modules/rea-agents/**/node_modules/@napi-rs/lzma-*").each do |platform|
      rm_r platform if platform.basename.to_s != "lzma-#{lzma_platform}"
    end

    generate_completions_from_executable(bin/"rea", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rea --version")
  end
end
