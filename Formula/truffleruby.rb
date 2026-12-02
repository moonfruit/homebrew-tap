class Truffleruby < Formula
  desc "GraalVM implementation of Ruby"
  homepage "https://github.com/truffleruby/truffleruby"
  version "40.1.0"
  license :cannot_represent # GraalVM Free Terms and Conditions

  if OS.mac?
    url "https://github.com/truffleruby/truffleruby/releases/download/graal-#{version}/truffleruby-#{version}-macos-aarch64.tar.gz"
    sha256 "373cfbdc39ce913fe2b8674e28b0224350823db301a899dbbc3babe7c50ee951"
  elsif Hardware::CPU.arm?
    url "https://github.com/truffleruby/truffleruby/releases/download/graal-#{version}/truffleruby-#{version}-linux-aarch64.tar.gz"
    sha256 "184693987df9a87168e2ab2259f3109e5595e931a6a9342a0b17e548f3f5bc70"
  else
    url "https://github.com/truffleruby/truffleruby/releases/download/graal-#{version}/truffleruby-#{version}-linux-amd64.tar.gz"
    sha256 "0211fdc9b057d26aa4ca50c84628d8aff47fe142f17fc0399a2b09329e4d84e6"
  end

  on_macos do
    depends_on arch: :arm64
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/truffleruby"
  end

  def caveats
    <<~EOS
      To use ruby, gem and bundle from this distribution, add to your PATH:
        #{opt_libexec}/bin

      Oracle GraalVM license: https://www.oracle.com/downloads/licenses/graal-free-license.html
    EOS
  end

  test do
    assert_equal "42", shell_output("#{bin}/truffleruby -rjson -e 'puts JSON.parse(\"42\")'").strip
    ENV.prepend_path "PATH", libexec/"bin"
    system libexec/"bin/gem", "--version"
  end
end
