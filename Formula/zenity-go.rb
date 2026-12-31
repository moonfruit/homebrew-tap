class ZenityGo < Formula
  desc "Zenity dialogs for Golang, Windows, macOS"
  homepage "https://pkg.go.dev/github.com/ncruces/zenity"
  url "https://github.com/ncruces/zenity/archive/refs/tags/v0.10.16.tar.gz"
  sha256 "61252326c6d822547594a3115abd8261d59167ccfc7dbebc0b2d7318083a68c3"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "27e930773c29f0e56559da0888086e74224e99aadcdca34ae949ab7f89f5121f"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "38edfa280e76e2a31c34dbadf438bc0815ed6592aadc652a022971a45b34f06f"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "38edfa280e76e2a31c34dbadf438bc0815ed6592aadc652a022971a45b34f06f"
    sha256 cellar: :any_skip_relocation, arm64_linux:       "eb3c1f8707b377d63f815f205f0b04dc9cc04e85e2b8238d50a5985ed95d5113"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "7c63a99abe3478fd8047ee370c5dda982d1f244074e75e17a29adf12791c0f1c"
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
