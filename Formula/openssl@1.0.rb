class OpensslAT10 < Formula
  desc "SSL/TLS cryptography library"
  homepage "https://openssl.org/"
  url "https://www.openssl.org/source/openssl-1.0.2u.tar.gz"
  sha256 "ecd0c6ffb493dd06707d38b14bb4d8c2288bb7033735606569d8f90f89669d16"
  revision 1

  livecheck do
    url "https://openssl-library.org/source/old/1.0.2/"
    regex(/href=.*?openssl[._-]v?(\d+(?:\.\d+)+[a-z]?)\.t/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 2
    manifest_sha256 "f0ad50f2f4af96fea5c782c9f46c9b815ea8299ee3dd5bb7c7669c37c2ccddfb"
    sha256 arm64_golden_gate: "3c05cfaa2aad7ad7ab358caa242c77ffcd036e2eefe8655cea30c6646617ff95"
    sha256 arm64_tahoe:       "159e09278cfcd1533a37ff183a551957fc72957e80796b525c105268ec517949"
    sha256 arm64_linux:       "c72a606811338ee83070c2fe55d0130de2b5c34bb17bbeb6fa16012dcb928dd4"
    sha256 x86_64_linux:      "07c5479f5d8969050b78c8ff6418159e8eae9eb0180ca06dd44144b1f8b1ca99"
  end

  keg_only :versioned_formula

  depends_on "ca-certificates"

  patch do
    url "https://gist.github.com/moonfruit/585c8973f9b97657de777e0c9eef22b2/raw/ee6744ce1685f691885e91f97cb4396d280a8e7d/openssl-1.0.2u-update-expiring-certificates.patch"
    sha256 "ccef15995b9983abf2bbaff7e12a867f7cd712a8ae341d4435da11df2ee1302b"
  end

  patch do
    on_macos do
      on_arm do
        url "https://gist.githubusercontent.com/felixbuenemann/5f4dcb30ebb3b86e1302e2ec305bac89/raw/b339a33ff072c9747df21e2558c36634dd62c195/openssl-1.0.2u-darwin-arm64.patch"
        sha256 "4ad22bcfc85171a25f035b6fc47c7140752b9ed7467bb56081c76a0a3ebf1b9f"
      end
    end
  end

  def install
    # OpenSSL will prefer the PERL environment variable if set over $PATH
    # which can cause some odd edge cases & isn't intended. Unset for safety,
    # along with perl modules in PERL5LIB.
    ENV.delete("PERL")
    ENV.delete("PERL5LIB")

    # -O2 or greater with clang > 13 causes elliptic curve miscompilation
    ENV.O1 if OS.mac? && MacOS.version >= :monterey && ENV.compiler == :clang

    ENV.deparallelize

    args = %W[
      --prefix=#{prefix}
      --openssldir=#{openssldir}
      no-ssl2
      no-ssl3
      no-zlib
      shared
      enable-cms
    ]
    if OS.mac?
      args += %W[darwin64-#{Hardware::CPU.arch}-cc enable-ec_nistp_64_gcc_128]
    elsif Hardware::CPU.intel?
      args << (Hardware::CPU.is_64_bit? ? "linux-x86_64" : "linux-elf")
    elsif Hardware::CPU.arm?
      args << (Hardware::CPU.is_64_bit? ? "linux-aarch64" : "linux-armv4")
    end

    openssldir.mkpath
    system "perl", "./Configure", *args
    system "make", "depend"
    system "make"
    system "make", "install", "MANDIR=#{man}", "MANSUFFIX=ssl"
    system "make", "test"
  end

  def openssldir
    etc/"openssl@1.0"
  end

  post_install_steps do
    symlink "{{etc}}/ca-certificates/cert.pem", "{{pkgetc}}/cert.pem", overwrite: true
  end

  def caveats
    <<~EOS
      A CA file has been bootstrapped using certificates from the system
      keychain. To add additional certificates, place .pem files in
        #{openssldir}/certs

      and run
        #{opt_bin}/c_rehash
    EOS
  end

  test do
    # Make sure the necessary .cnf file exists, otherwise OpenSSL gets moody.
    assert_path_exists openssldir/"openssl.cnf", "OpenSSL requires the .cnf file for some functionality"

    # Check OpenSSL itself functions as expected.
    (testpath/"testfile.txt").write("This is a test file")
    expected_checksum = "e2d0fe1585a63ec6009c8016ff8dda8b17719a637405a4e23c0ff81339148249"
    system "#{bin}/openssl", "dgst", "-sha256", "-out", "checksum.txt", "testfile.txt"
    open("checksum.txt") do |f|
      checksum = f.read(100).split("=").last.strip
      assert_equal checksum, expected_checksum
    end
  end
end
