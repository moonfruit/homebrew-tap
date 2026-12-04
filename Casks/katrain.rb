cask "katrain" do
  arch arm: "arm64", intel: "x86_64"

  version "1.20.1"
  sha256 arm:   "b4a3c43e062fd87cbbe2e7e5b019f57d1d9c269ceeb62fdc22a9546aa42c4b33",
         intel: "9588b62a099673fa9e9fe5570290f5b68b22dff45e866e79b4572e0929a05971"

  url "https://github.com/sanderland/katrain/releases/download/v#{version}/KaTrain-#{version}-#{arch}.dmg"
  name "KaTrain"
  desc "Tool for analyzing games and playing go with AI feedback from KataGo"
  homepage "https://github.com/sanderland/katrain"

  depends_on :macos

  app "KaTrain.app"

  zap trash: "~/.katrain"
end
