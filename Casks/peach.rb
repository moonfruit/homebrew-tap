cask "peach" do
  arch arm: "arm64", intel: "x86_64"

  version "0.65.0"
  sha256 arm:   "b0331d8d2a05cfbfa19958d396790d1efbf2ffb1c71aeee595d2fbab78f9b6cb",
         intel: "ea5d0744079f3ff28cc280416a7c62b2fccc44c34e4fa0455e7cd7d52f74102e"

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
