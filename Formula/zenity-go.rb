class ZenityGo < Formula
  desc "Zenity dialogs for Golang, Windows, macOS"
  homepage "https://pkg.go.dev/github.com/ncruces/zenity"
  url "https://github.com/ncruces/zenity/archive/refs/tags/v0.10.15.tar.gz"
  sha256 "ed900c7f0a16976fa57c06000f4a9e06e65dce669a475f54d52ddc2b77027e24"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 2
    manifest_sha256 "1b84576cc9beff8dbdfd29bb049a0ebb18eb90bbdcfb172a871cb357a795cca8"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "e11b841334d89bb1e4cf68dacaad005d4d2a7028f0c19ef80e3c360f9a03b6b3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "e11b841334d89bb1e4cf68dacaad005d4d2a7028f0c19ef80e3c360f9a03b6b3"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "9b733d10c5756aaedee02b20f9cecefb518ad3a6dbab0fb98e2a599fd8223fb1"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "7493720c0233d1419da9ac1022dcc02783c2bed30df3e2f6f827ed356ac4720a"
  end

  depends_on "go" => :build

  conflicts_with "zenity", because: "both install `zenity` binaries"

  def install
    # The native Linux backend just shells out to the system `zenity`, so on
    # Linux build the Windows executable instead, for use under WSL. GOARCH is
    # left to follow the host, so amd64/arm64 map to the matching Windows arch.
    if OS.linux?
      ENV["GOOS"] = "windows"
      system "go", "build", *std_go_args(ldflags: "-s -w", output: libexec/"zenity.exe"), "./cmd/zenity"
      (bin/"zenity").write_env_script libexec/"zenity.exe", "--unixeol --wslpath", {}
    else
      system "go", "build", *std_go_args(ldflags: "-s -w", output: bin/"zenity"), "./cmd/zenity"
    end
  end

  test do
    # A Windows executable cannot run on a non-WSL Linux host, so just check it
    # was produced; macOS and WSL can actually drive a dialog.
    if OS.linux? && !OS.wsl?
      assert_path_exists libexec/"zenity.exe"
    else
      pipe_output "#{bin}/zenity --progress --auto-close"
    end
  end
end
