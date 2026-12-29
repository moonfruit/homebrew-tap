class Hghub < Formula
  desc "Third-party YellowFruit short drama client"
  homepage "https://github.com/moonfruit/HGhub"
  url "https://github.com/moonfruit/HGhub/archive/refs/tags/v1.2.1.tar.gz"
  sha256 "a1ef316780a4ff143308a70e47626d998b66b2b77f7a4a2c6026252a29b67596"
  license "PolyForm-Noncommercial-1.0.0"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 2
    manifest_sha256 "0baede4679c25823bcc881028a97ae877c837893f33b764d87430c512dcdad01"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "c70888230c871aa98aefe26513e3be18de53f4ca7a9622032ad11d42a6b5388f"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "c9c25bd4cdfd57cfaa99839e9b3f68b89c4e35fd73d38f5bd88db2c225198ee0"
  end

  depends_on "node" => :build
  depends_on "pnpm" => :build
  depends_on "rust" => :build
  depends_on :macos

  # pnpm and Cargo download the dependencies pinned by the upstream lockfiles.
  allow_network_access! :build

  def install
    system "pnpm", "install", "--frozen-lockfile"
    system "pnpm", "app:build", "--bundles", "app", "--", "--locked"

    prefix.install "src-tauri/target/release/bundle/macos/HGhub.app"
    system "/usr/bin/codesign", "--force", "--sign", "-", prefix/"HGhub.app"
    bin.write_exec_script prefix/"HGhub.app/Contents/MacOS/huangguo-client"
    mv bin/"huangguo-client", bin/"hghub"
  end

  def caveats
    <<~EOS
      To make HGhub available in Launchpad, create a symlink:
        ln -s #{opt_prefix}/HGhub.app /Applications/HGhub.app
    EOS
  end

  test do
    app = prefix/"HGhub.app"
    plist = app/"Contents/Info.plist"
    assert_match version.to_s,
                 shell_output("/usr/bin/plutil -extract CFBundleShortVersionString raw #{plist}")
    assert_equal "com.hghub.huangguo",
                 shell_output("/usr/bin/plutil -extract CFBundleIdentifier raw #{plist}").strip
    assert_path_exists app/"Contents/MacOS/huangguo-client"
    system "/usr/bin/codesign", "--verify", "--strict", app
  end
end
