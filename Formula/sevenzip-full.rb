class SevenzipFull < Formula
  desc "7-Zip is a file archiver with a high compression ratio"
  homepage "https://7-zip.org"
  url "https://github.com/ip7z/7zip/archive/refs/tags/26.06.tar.gz"
  sha256 "63bbf0ede83e4286ec8a2905ed732a12acc36dd4771984d870b054240ce761fa"
  license all_of: ["LGPL-2.1-or-later", "BSD-3-Clause", "BSD-2-Clause", :public_domain, :cannot_represent] # unRAR
  revision 1
  head "https://github.com/ip7z/7zip.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "7ff39677f888038583e071be7c4b86e6250daf980f44b853774157553d74e7dd"
    sha256 cellar: :any, arm64_golden_gate: "18d938d5d7f11f45b2544938d2ff81cacd49013ddd3e29585081a5f3af460e80"
    sha256 cellar: :any, arm64_tahoe:       "a3f42dab8b80081845b960a649f869fb9e94e95174d0deb3da5c7b52414546fd"
    sha256 cellar: :any, arm64_linux:       "49c652cbdb6a2cd879aadcadeb920489e0219584bd1c8a1603dd7468a9855a52"
    sha256 cellar: :any, x86_64_linux:      "29053461e78ad423da15a6554f317dc74e82c8cbd6e85529eadf312c93cc0c3e"
  end

  conflicts_with "sevenzip", because: "both install `7z`, `7za`, `7zr` and `7zz` binaries"

  # TODO: remove after p7zip is replaced by sevenzip
  link_overwrite "bin/7z", "bin/7za", "bin/7zr"

  deny_network_access!

  def install
    arch = Hardware::CPU.intel? ? "x64" : Hardware::CPU.arch
    compiler = ENV.compiler[/clang|gcc/]
    makefile = if OS.mac?
      "../../cmpl_mac_#{arch}.mak"
    elsif Hardware::CPU.arm64?
      "../../cmpl_#{compiler}_#{arch}.mak"
    else
      # ASM on Linux x86_64 needs UASM (non-free according to Debian) or Asmc (no tags)
      "../../cmpl_#{compiler}.mak"
    end

    {
      "CPP/7zip/Bundles/Alone"     => "7za",
      "CPP/7zip/Bundles/Alone2"    => "7zz",
      "CPP/7zip/Bundles/Alone7z"   => "7zr",
      "CPP/7zip/Bundles/Format7zF" => "7z.so",
      "CPP/7zip/Bundles/SFXCon"    => "7zCon",
      "CPP/7zip/UI/Console"        => "7z",
    }.each do |builddir, binary|
      # No `make install`: https://sourceforge.net/p/sevenzip/discussion/45797/thread/1d5b04f2f1/
      # Install into libexec and use exec scripts so that -sfx can find 7zCon.sfx
      system "make", "-C", builddir, "-f", makefile, "O=_o"
      libexec.install "#{builddir}/_o/#{binary}"
    end
    libexec.install libexec/"7zCon" => "7zCon.sfx"
    bin.write_exec_script libexec/"7z", libexec/"7za", libexec/"7zr", libexec/"7zz"
    lib.install_symlink libexec/"7z.so"
    lib.install_symlink libexec/"7z.so" => shared_library("lib7z")
    prefix.install_metafiles buildpath/"DOC"
  end

  test do
    (testpath/"foo.txt").write("hello world!\n")
    %w[7z 7za 7zr 7zz].each do |exe|
      mkdir exe do
        system bin/exe, "a", "-t7z", "foo.7z", testpath/"foo.txt"
        system bin/exe, "e", "foo.7z", "-oout"
        assert_equal "hello world!\n", File.read("out/foo.txt")
      end
      output = shell_output("#{bin}/#{exe} i")
      refute_match "Error", output
      assert_match "lzma", output
    end

    rar = "UmFyIRoHAQDz4YLrCwEFBwAGAQGAgIAAjwJVDRkCAp8ABIkEpIMCRlK0o4AFAQdiaWcudHh0x4EcJVQvsy3YVzN1Bw+" \
          "HA4t/jDAfZ+tOWDXPSpX8yB13VlEDBQQA"
    (testpath/"big.rar").binwrite(rar.unpack1("m"))
    system bin/"7zz", "e", "big.rar", "-oout"
    assert_equal "#{"hello world! " * 40}\n", (testpath/"out/big.txt").read

    (testpath/"test7z.c").write <<~C
      #include <stdint.h>
      #include <stdio.h>
      #include <string.h>

      typedef int32_t HRESULT;
      #define S_OK ((HRESULT)0L)
      #define SUCCEEDED(hr) (((HRESULT)(hr)) >= 0)

      typedef uint16_t VARTYPE;
      #define VT_UI4 19

      typedef struct tagPROPVARIANT {
        VARTYPE vt;
        uint16_t wReserved1;
        uint16_t wReserved2;
        uint16_t wReserved3;
        union {
          uint32_t ulVal;
          int32_t  lVal;
          uint64_t uhVal;
          int64_t  hVal;
          int16_t  iVal;
          uint16_t uiVal;
          char     cVal;
          unsigned char bVal;
          int      intVal;
          unsigned int uintVal;
        };
      } PROPVARIANT;

      typedef int PROPID;

      HRESULT GetModuleProp(PROPID propID, PROPVARIANT *value);

      int main(void) {
        PROPVARIANT val;
        memset(&val, 0, sizeof(val));

        HRESULT hr = GetModuleProp(1, &val); // 1 = kVersion

        if (!SUCCEEDED(hr) || val.vt != VT_UI4) {
          printf("GetModuleProp failed\\n");
          return 1;
        }

        unsigned major = val.ulVal >> 16;
        unsigned minor = val.ulVal & 0xFFFF;

        printf("%02u.%02u", major, minor);
        return 0;
      }
    C

    system ENV.cc, "test7z.c", "-L#{lib}", "-l7z", "-o", "test7z"
    output = shell_output("./test7z").strip
    assert_equal version.to_s, output
  end
end
