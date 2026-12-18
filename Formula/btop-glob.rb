class BtopGlob < Formula
  desc "Resource monitor with glob patterns for disk mount points"
  homepage "https://github.com/moonfruit/btop"
  url "https://github.com/moonfruit/btop/archive/refs/tags/v1.4.8-moonfruit.tar.gz"
  version "1.4.8-moonfruit"
  sha256 "bed7d8d48a7082ee714b71b9d34f5b0b5645749a864e0a866dfde3d142c6c0ae"
  license "Apache-2.0"
  head "https://github.com/moonfruit/btop.git", branch: "moonfruit"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "3a8873b5a95d22907297f4e7233c6f0109cef4dd8b155fbebd645575e5956b34"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "199990188343f141e7f5d8966764685a4f9a5dba2253e582436cdb65c8d1ae5e"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "9919e3fdbef50b7913ac87d3093b838aa92ff98cbf6cdfb9535f3622ee711562"
    sha256 cellar: :any,                 arm64_linux:       "b5b5925ea69f2f2a980787bf802768703a0da9ca4f883a1461d94148b162445b"
    sha256 cellar: :any,                 x86_64_linux:      "96615b6463ae12a4cb2ce66ac7205a2e0b7470174131230b2a1aafe36c2ac30a"
  end

  keg_only "it installs the same files as btop"

  depends_on "lowdown" => :build

  on_macos do
    depends_on "llvm" => :build if DevelopmentTools.clang_build_version <= 1600
  end

  fails_with :clang do
    build 1600
    cause "Requires C++23 support for `std::ranges::to`"
  end

  fails_with :gcc do
    version "13"
    cause "Requires C++23 support for `std::ranges::to`"
  end

  deny_network_access!

  def install
    system "make", "CXX=#{ENV.cxx}", "STRIP=true"
    system "make", "PREFIX=#{prefix}", "install"
  end

  test do
    assert_path_exists man1/"btop.1"
    assert_match "/mnt/**/disk?", shell_output("#{bin}/btop --default-config")
  end
end
