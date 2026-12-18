class ReaAgents < Formula
  desc "Reverse engineer anything from your terminal or agent via CLI and MCP"
  homepage "https://github.com/morluto/rea"
  url "https://registry.npmjs.org/rea-agents/-/rea-agents-7.2.0.tgz"
  sha256 "1c49ea2df2187a1dcb80add4a271cc981293d9cb99184128dce89607957d93f8"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "295f399b621919baec3a53f97f1a950280819852651ce0d41b796e33abaca1e8"
    sha256 cellar: :any,                 arm64_golden_gate: "6c0fb265c76691bc5c27d0d8765e3fcb1766e23a3e9d167d0529b58c891abc8e"
    sha256 cellar: :any,                 arm64_tahoe:       "6c0fb265c76691bc5c27d0d8765e3fcb1766e23a3e9d167d0529b58c891abc8e"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "fea259d0cecbeebe887686e0c278a08201a6fb3e9664607bcbd5d7d4f9768ea3"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "ac8824d547cf7edaf7a96deb301d3ec1bbbfef294311034e8d583d7e062fb481"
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
