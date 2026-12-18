class BtopGlob < Formula
  desc "Resource monitor with glob patterns for disk mount points"
  homepage "https://github.com/moonfruit/btop"
  url "https://github.com/moonfruit/btop/archive/refs/tags/v1.4.8-moonfruit.tar.gz"
  version "1.4.8-moonfruit"
  sha256 "bed7d8d48a7082ee714b71b9d34f5b0b5645749a864e0a866dfde3d142c6c0ae"
  license "Apache-2.0"
  head "https://github.com/moonfruit/btop.git", branch: "moonfruit"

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
