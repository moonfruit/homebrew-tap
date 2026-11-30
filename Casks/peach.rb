cask "peach" do
  arch arm: "arm64", intel: "x86_64"

  version "0.64.0"
  sha256 arm:   "becb7ca914b440ce200b349b715d58decaf5e708bb2250d750c6013ce36de056",
         intel: "b35dc73f6ca0e643eeed4243ccd7acc61dfbf4f8f81da96c8bbc636e051b140d"

  url "https://github.com/peach-mitao/peach/releases/download/v#{version}/Peach-#{version}-macos-#{arch}.dmg"
  name "Peach"
  desc "Local-first video metadata scraper and media manager"
  homepage "https://github.com/peach-mitao/peach"

  depends_on macos: :sequoia

  app "Peach.app"

  caveats <<~EOS
    Peach is not notarized and macOS may report that it is damaged. If so,
    remove the quarantine attribute before opening it:
      /usr/bin/xattr -dr com.apple.quarantine "#{appdir}/Peach.app"
  EOS
end
