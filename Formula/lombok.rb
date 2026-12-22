class Lombok < Formula
  desc "Generate Java boilerplate code from annotations"
  homepage "https://projectlombok.org/"
  url "https://projectlombok.org/downloads/lombok-1.18.48.jar"
  sha256 "85477a4655ebb2c074a9099cfb749be454449fee564d4282610df1b85f7c508b"
  license "MIT"

  livecheck do
    url "https://github.com/projectlombok/lombok"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on "openjdk"

  deny_network_access!

  def install
    libexec.install "lombok-#{version}.jar" => "lombok.jar"
    bin.write_jar_script libexec/"lombok.jar", "lombok"
  end

  def caveats
    <<~EOS
      JVM option for Eclipse JDT LS
        -javaagent:#{opt_libexec}/lombok.jar
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/lombok version")
    system formula_opt_bin("openjdk")/"java", "-javaagent:#{opt_libexec}/lombok.jar", "-version"

    (testpath/"Person.java").write <<~JAVA
      class Person {
        @lombok.Getter private String name;
      }
    JAVA
    assert_match "public String getName()", shell_output("#{bin}/lombok delombok -p Person.java")
  end
end
