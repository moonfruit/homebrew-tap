cask "katrain" do
  arch arm: "arm64", intel: "x86_64"

  version "1.21.0"
  sha256 arm:   "3159e1963b70e0e0338c380df0ea6356f98ab892300400328fb03479352c7321",
         intel: "85281132acfac4e1e5271bb001fa3ab8e5c792deef8a63a2133c37e4f8ab3963"

  url "https://github.com/sanderland/katrain/releases/download/v#{version}/KaTrain-#{version}-#{arch}.dmg"
  name "KaTrain"
  desc "Tool for analyzing games and playing go with AI feedback from KataGo"
  homepage "https://github.com/sanderland/katrain"

  depends_on :macos

  app "KaTrain.app"

  zap trash: "~/.katrain"
end
