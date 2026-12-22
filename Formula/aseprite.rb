class Aseprite < Formula
  desc "Animated sprite editor and pixel art tool"
  homepage "https://www.aseprite.org/"
  url "https://github.com/aseprite/aseprite/releases/download/v1.3.18.7/Aseprite-v1.3.18.7-Source.zip"
  sha256 "51942914c0d714a840e9e4c69a88e5455b83c15c32005f811263773fda620618"
  license :cannot_represent # Aseprite EULA prohibits redistribution of compiled builds.

  depends_on "cmake" => :build
  depends_on "ninja" => :build

  uses_from_macos "curl"

  on_linux do
    depends_on arch: :x86_64
    depends_on "fontconfig"
    depends_on "libx11"
    depends_on "libxcb"
    depends_on "libxcursor"
    depends_on "libxi" => :no_linkage # Loaded dynamically by LAF for XInput.
    depends_on "libxrandr"
    depends_on "mesa"
    depends_on "openssl@4"
  end

  resource "skia" do
    version "m124-08a5439a6b"
    on_macos do
      on_arm do
        url "https://github.com/aseprite/skia/releases/download/#{version}/Skia-macOS-Release-arm64.zip"
        sha256 "22663000967fc2c3f1a78190082228474955de02ffd13a352b39a48b204dac9a"
      end
      on_intel do
        url "https://github.com/aseprite/skia/releases/download/#{version}/Skia-macOS-Release-x64.zip"
        sha256 "c11c5fbfa3f8cdefa2255d37cdd1eca823d195ff61929f457a4714f1b6db500a"
      end
    end
    on_linux do
      url "https://github.com/aseprite/skia/releases/download/#{version}/Skia-Linux-Release-x64.zip"
      sha256 "a327e89b244f24cecaa34eb37544bae00d447b96c583d26ed29d6a3ad2e8a8b8"
    end
  end

  resource "strings" do
    url "https://github.com/aseprite/strings/archive/0a3cef0b825be6b4e18dff331386380181b1d743.tar.gz"
    sha256 "dfb63c3bfd79fcade99b256660d6bf78aeed1e1984bd3bed8d61adc0e5f47911"
  end

  deny_network_access!

  def install
    skia_tag = (buildpath/"laf/misc/skia-tag.txt").read.strip
    odie "Update the Skia resource to #{skia_tag}" if resource("skia").version.to_s != skia_tag
    (buildpath/"skia").install resource("skia")

    # Keep the English strings shipped with this release.
    strings = buildpath/"data/strings"
    resource("strings").stage do
      strings.install Dir["*.ini", "LICENSE.txt", "README.md"] - ["en.ini"]
    end

    # Release archives have no Git metadata and default to a -dev version.
    inreplace "src/ver/CMakeLists.txt", /^set\(VERSION ".+"\)$/, "set(VERSION \"#{version}\")"
    skia_arch = Hardware::CPU.arm? ? "arm64" : "x64"
    args = %W[
      -DSKIA_DIR=#{buildpath}/skia
      -DSKIA_LIBRARY_DIR=#{buildpath}/skia/out/Release-#{skia_arch}
      -DUSE_SHARED_CURL=ON
      -DUPDATE_VERSION_WITH_GIT=OFF
      -DENABLE_UPDATER=OFF
    ]
    args << "-DENABLE_DESKTOP_INTEGRATION=ON" if OS.mac?
    args << "-DPNG_ARM_NEON=on" if Hardware::CPU.arm?
    targets = ["aseprite"]
    targets << "AsepriteThumbnailer" if OS.mac?
    system "cmake", "-S", ".", "-B", "build", "-G", "Ninja", *std_cmake_args, *args
    system "cmake", "--build", "build", "--target", *targets

    if OS.mac?
      prefix.install "build/bin/Aseprite.app"
      app = prefix/"Aseprite.app"
      contents = app/"Contents"
      (contents/"Resources").install "build/bin/icudtl.dat"
      { "Aseprite" => "hd/asehd", "Document" => "doc256", "Extension" => "ext256" }.each do |name, icon|
        system "sips", "-s", "format", "icns", "data/icons/#{icon}.png", "--out", contents/"Resources/#{name}.icns"
      end
      (contents/"PlugIns").install "build/bin/AsepriteThumbnailer.appex"
      system "codesign", "--force", "--sign", "-", "--entitlements",
             "src/desktop/osx/AsepriteThumbnailer.entitlements", contents/"PlugIns/AsepriteThumbnailer.appex"
      system "codesign", "--force", "--sign", "-", app
      # Aseprite locates its resources relative to the executable path on macOS.
      bin.write_exec_script contents/"MacOS/aseprite"
    else
      libexec.install "build/bin/aseprite", "build/bin/data", "build/bin/icudtl.dat"
      bin.install_symlink libexec/"aseprite"
      (share/"applications").install "src/desktop/linux/aseprite.desktop"
      (share/"mime/packages").install "src/desktop/linux/mime/aseprite.xml"
      (share/"icons/hicolor/256x256/apps").install "data/icons/ase256.png" => "aseprite.png"
    end
  end

  def caveats
    return unless OS.mac?

    <<~EOS
      To make Aseprite available in Finder, create a symlink:
        ln -s #{opt_prefix}/Aseprite.app /Applications/Aseprite.app
    EOS
  end

  test do
    if OS.mac?
      # Even batch mode registers an NSApplication, which the test sandbox blocks.
      app = prefix/"Aseprite.app"
      contents = app/"Contents"
      assert_equal version.to_s,
                   shell_output("plutil -extract CFBundleShortVersionString raw #{contents}/Info.plist").strip
      assert_match (contents/"MacOS/aseprite").to_s, (bin/"aseprite").read
      assert_path_exists contents/"PlugIns/AsepriteThumbnailer.appex"
      system "codesign", "--verify", "--deep", "--strict", app
      data = contents/"Resources/data"
    else
      ENV["ASEPRITE_USER_FOLDER"] = testpath
      assert_equal "Aseprite #{version}", shell_output("#{bin}/aseprite --version").strip
      system bin/"aseprite", "-b", test_fixtures("test.png"), "--save-as", "test.aseprite"
      system bin/"aseprite", "-b", "test.aseprite", "--save-as", "export.png"
      assert_equal "\x89PNG\r\n\x1a\n".b, File.binread("export.png", 8)
      data = libexec/"data"
    end
    assert_path_exists data/"gui.xml"
    assert_path_exists data/"strings/zh_Hans.ini"
  end
end
