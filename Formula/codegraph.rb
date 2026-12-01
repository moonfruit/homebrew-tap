class Codegraph < Formula
  desc "Local-first code intelligence for AI agents via MCP"
  homepage "https://github.com/colbymchenry/codegraph"
  url "https://registry.npmjs.org/@colbymchenry/codegraph/-/codegraph-1.6.6.tgz"
  sha256 "9cc0fca0ac612f575c5168ee12525d70a362a13a71022d4365e26252471240b0"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "0db12c101732cbdc1d3718276d9bc216448c6d50093853f7d3261526713ba0fc"
    sha256 cellar: :any,                 arm64_golden_gate: "ffeacfb48570453c4a4d9883a9791e1da8342d375faa0216b8eab504870cd05c"
    sha256 cellar: :any,                 arm64_tahoe:       "ffeacfb48570453c4a4d9883a9791e1da8342d375faa0216b8eab504870cd05c"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "d3246288b7490c51904f05d74ab9d8af52b8751dcbaa79a26321e3a9be799922"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "b77b55be5ecdb696ca0ac46552b803e87e765f3c04dfe902026558cde86dbd18"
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
