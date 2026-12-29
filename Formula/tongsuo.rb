class Tongsuo < Formula
  desc "Modern Cryptographic Primitives and Protocols Library"
  homepage "https://github.com/Tongsuo-Project/Tongsuo"
  url "https://github.com/Tongsuo-Project/Tongsuo/archive/refs/tags/8.5.0.tar.gz"
  sha256 "505085d457214e5662ea7109c3919fb75f695edf74c91ec6f690da0e58c07dea"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 1
    manifest_sha256 "837af034967228dead593f6d19a579ebdfd11eb297ce96803fc4c567e31610b1"
    sha256 arm64_golden_gate: "84c9811a28e8eaccf3f2c8b15a209f6693252eaef1c563f1eec8e0113beae75d"
    sha256 arm64_tahoe:       "a85f557bf1f2f1cc3e993df02de76aeace7b656b31797929f8a467bfcccc7b5e"
    sha256 arm64_linux:       "e5a4ec3ea174b2c100c944df1c817bb6c286af9483ab3c8682a8f79d0917d099"
    sha256 x86_64_linux:      "801e4b5eda574fb041ce705f3391ceac4178f16d93aaa13857962217a4876f0e"
  end

  keg_only "conflicts with openssl"

  depends_on "ca-certificates"

  # Tests require network access
  allow_network_access! :build

  def install
    openssldir.mkpath
    system "./config", "--prefix=#{prefix}", "--openssldir=#{openssldir}", "--libdir=lib", "--release", "enable-ntls"
    system "perl", "configdata.pm", "--dump"
    system "make"
    system "make", "install"
    # `test_app` runs `openssl` without arguments, which waits on stdin in Tongsuo
    system "make", "HARNESS_JOBS=#{ENV.make_jobs}", "test", "TESTS=-test_app"
  end

  def openssldir
    etc/"tongsuo"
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
    (testpath/"testfile.txt").write("This is a test file")
    expected_checksum = "ba7cc1a5be11d5f00dc8a88a9fedd74ccc9faf4655da08b7be3ae7e3954c76f1"
    system bin/"tongsuo", "dgst", "-sm3", "-out", "checksum.txt", "testfile.txt"
    open("checksum.txt") do |f|
      checksum = f.read(100).split("=").last.strip
      assert_equal checksum, expected_checksum
    end
  end
end
