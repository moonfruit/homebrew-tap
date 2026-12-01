class Codegraph < Formula
  desc "Local-first code intelligence for AI agents via MCP"
  homepage "https://github.com/colbymchenry/codegraph"
  url "https://registry.npmjs.org/@colbymchenry/codegraph/-/codegraph-1.6.6.tgz"
  sha256 "9cc0fca0ac612f575c5168ee12525d70a362a13a71022d4365e26252471240b0"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "d295db5a547d15b62a0f4889b7fe07f91030d68bf9e27ebdadb21bc0ad7ae17b"
    sha256 cellar: :any,                 arm64_golden_gate: "151a9a4a21653cfbd196280920410429f01cab78941c0386375c1aee0771d1e4"
    sha256 cellar: :any,                 arm64_tahoe:       "151a9a4a21653cfbd196280920410429f01cab78941c0386375c1aee0771d1e4"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "648d7fef6205d36691b3c9c34591f58aeafd35c9e6fbfca0d493bf7c0acda5b1"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "ee6b09a9818427f53e3a451f5f34a2b8ce246f20fa11b5445df8bd272682ecc2"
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
