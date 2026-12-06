class Truffleruby < Formula
  desc "GraalVM implementation of Ruby"
  homepage "https://github.com/truffleruby/truffleruby"
  version "40.1.1"
  license :cannot_represent # GraalVM Free Terms and Conditions

  if OS.mac?
    url "https://github.com/truffleruby/truffleruby/releases/download/graal-#{version}/truffleruby-#{version}-macos-aarch64.tar.gz"
    sha256 "45a9ee573caf303bec142eda6a5b72864f37ca1863aec08a8bbce4b136827d7b"
  elsif Hardware::CPU.arm?
    url "https://github.com/truffleruby/truffleruby/releases/download/graal-#{version}/truffleruby-#{version}-linux-aarch64.tar.gz"
    sha256 "ddd666b7597ac346a84d28665958320ef9ecab67fcbb964733318a9bff644661"
  else
    url "https://github.com/truffleruby/truffleruby/releases/download/graal-#{version}/truffleruby-#{version}-linux-amd64.tar.gz"
    sha256 "374e0c6c5a7f129e97bdbd28b2467553c1c3090f69707f309c8ea17bd1e622dd"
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
