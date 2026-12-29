class Tscurl < Formula
  desc "CURL that support TLCP"
  homepage "https://github.com/Tongsuo-Project/curl"
  url "https://github.com/Tongsuo-Project/curl/archive/refs/tags/v2025.3.9-SM.tar.gz"
  sha256 "5948965f5b9c2975fe5ced0d152fcf1cce66ecf138afde6cfe24a8b615013240"
  license "curl"
  revision 3
  head "https://github.com/Tongsuo-Project/curl.git", branch: "master"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)(?:-SM)?$/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 1
    manifest_sha256 "6523be78da6cd9d33950009aa7643be8cc8d481d1bfc13d88bb164dd11714006"
    sha256 cellar: :any, arm64_golden_gate: "fc4e26a9e1952adef07675034d242cb4621d38026849e2eb6c9652695297850e"
    sha256 cellar: :any, arm64_tahoe:       "f1dd050c46185f210ef861e94148fc01c9051c6c2e78191c56a784a9c8280547"
    sha256 cellar: :any, arm64_linux:       "142625b301e70944c345b4aae8f563c831d39640b552da186c6867badc4b7739"
    sha256 cellar: :any, x86_64_linux:      "395038bd1dc2f6867ae3e3f58217f875d3f864847689a95c5e3318ec94101e6a"
  end

  keg_only "conflicts with curl"

  depends_on "autoconf" => :build
  depends_on "automake" => :build
  depends_on "libtool" => :build
  depends_on "pkg-config" => :build
  depends_on "brotli"
  depends_on "libnghttp2"
  depends_on "tongsuo"
  depends_on "zstd"

  on_linux do
    depends_on "zlib-ng-compat"
  end

  def install
    system "git", "apply", "tongsuo.patch"
    system "autoreconf", "--force", "--install", "--verbose"

    args = %W[
      --program-prefix=ts
      --disable-silent-rules
      --with-ssl=#{formula_opt_prefix("tongsuo")}
      --without-ca-bundle
      --without-ca-path
      --with-ca-fallback
      --without-ldap
      --without-libpsl
    ]

    system "./configure", *args, *std_configure_args
    system "make", "install"
  end

  test do
    system bin/"tscurl", "--tlcp", "-fk", "https://tlcp.gmssl.cn/"
  end
end
