class Ngrrram < Formula
  desc "TUI tool to help you type faster and learn new layouts"
  homepage "https://github.com/wintermute-cell/ngrrram/"
  url "https://github.com/wintermute-cell/ngrrram/archive/refs/tags/v1.0.3.tar.gz"
  sha256 "6979fe829e773489cc22e45e37784565f2b8e514047e48e64909fa5ff93696af"
  license "GPL-3.0-or-later"
  revision 2

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    rebuild 2
    manifest_sha256 "4b83b1f40ebcc2e49e274e3497f0c924f178d228326f302f8e906b4092b33f30"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "6c6cdb825e938c1b821e8ba1f9266530ee5aaea379fc776b80182dcc799147d3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "66209f9509e0e0dc5fdfefff26bf80696325b9ec1f3dd8effd799f060e7ec3a6"
    sha256 cellar: :any,                 arm64_linux:       "6d4336ec622b53d1dfec62334fc5961b3bb97f15123cb86933e7e5cbfd97f065"
    sha256 cellar: :any,                 x86_64_linux:      "65aee8cadef0fda0ed3c180d96184ce5847a06683b2e1b1a989ae20704cd4aba"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system bin/"ngrrram", "--help"
  end
end
