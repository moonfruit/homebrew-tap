class ReaAgents < Formula
  desc "Reverse engineer anything from your terminal or agent via CLI and MCP"
  homepage "https://github.com/morluto/rea"
  url "https://registry.npmjs.org/rea-agents/-/rea-agents-7.1.0.tgz"
  sha256 "a5df17c007fd6a85072a368c9b944f57699185909cdeee690d0ba274cbebf439"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "dabaa7cea8761fb4208a7e28a4853dc48788a94b7546e6c570a9f04a9a3c557c"
    sha256 cellar: :any,                 arm64_golden_gate: "ba637f04ae438723c1abd033115d1049368d7467db7baf5996c20128ca78f0e1"
    sha256 cellar: :any,                 arm64_tahoe:       "ba637f04ae438723c1abd033115d1049368d7467db7baf5996c20128ca78f0e1"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "59b6a2839c40185b12880b6b424a9c33b872de914cecce0dcf573651a1a19cdd"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "7dac21ca9e832b8d265693b8fcb5c90fbf20ea6f74c5b4f261bd1d51cc9f864b"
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
