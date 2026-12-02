class Codegraph < Formula
  desc "Local-first code intelligence for AI agents via MCP"
  homepage "https://github.com/colbymchenry/codegraph"
  url "https://registry.npmjs.org/@colbymchenry/codegraph/-/codegraph-1.6.7.tgz"
  sha256 "9099b4baa4287111f085feae21804dc9a4c57e83710204004ae83b0e3ef8133d"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "a6f244ed1e2318e489cbc8d6eb54f49a41bbb21444b5f61bec5637132c5bc338"
    sha256 cellar: :any,                 arm64_golden_gate: "125e19cfadf1aee07aa57b258e3c9648f2c825eccf6c429af7bf67a066ae61a6"
    sha256 cellar: :any,                 arm64_tahoe:       "125e19cfadf1aee07aa57b258e3c9648f2c825eccf6c429af7bf67a066ae61a6"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "fbef3d8de787850c1a0cd6c7bed72fed10ebeac5e7118f5602d7b1dad2f736df"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "5804f0672f9e3787081b2b6fbf481cbf6a181b6a3b3f7728fa56e75e1e86278a"
  end

  depends_on "node" => :test
  # Upstream blocks Node >= 25 (V8 turboshaft WASM Zone OOM), see
  # https://github.com/colbymchenry/codegraph/issues/81
  depends_on "node@24"

  def install
    system "npm", "install", *std_npm_args
    # Use node@24 instead of the vendored Node runtime
    bundle = libexec.glob("lib/node_modules/@colbymchenry/codegraph/node_modules/@colbymchenry/codegraph-*")
                    .first.relative_path_from(libexec)
    rm libexec/bundle/"node"
    (bin/"codegraph").write <<~SH
      #!/bin/bash
      exec "#{formula_opt_bin("node@24")}/node" --liftoff-only --disable-warning=ExperimentalWarning \\
        "#{opt_libexec}/#{bundle}/lib/dist/bin/codegraph.js" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codegraph --version")

    # When this fails, upstream supports the latest Node again:
    # switch back to `depends_on "node"` and drop this check
    entry = libexec.glob("lib/node_modules/@colbymchenry/codegraph/node_modules/@colbymchenry/codegraph-*").first
    output = shell_output("#{formula_opt_bin("node")}/node #{entry}/lib/dist/bin/codegraph.js --version 2>&1", 1)
    assert_match "Unsupported Node.js version", output
  end
end
