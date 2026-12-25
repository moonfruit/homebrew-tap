cask "happier" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "darwin", linux: "linux"
  ext = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.2.30"
  sha256 arm:          "ecf2cb46b14ad7d8480d60431c9bca85b3f3fb7c6e924a114543936e069b203f",
         intel:        "8406fa54b448c417184d04a289ba245fb8dd812f5143764ee1ac575760d60fba",
         x86_64_linux: "22905eb79f5052763df533909d6da8c5fe70d2f6cb543973dbac336ff8b144e6"

  on_macos do
    depends_on macos: :ventura

    app "Happier.app"

    uninstall quit: "dev.happier.app"

    zap trash: [
      "~/Library/Application Support/dev.happier.app",
      "~/Library/Caches/dev.happier.app",
      "~/Library/Logs/dev.happier.app",
      "~/Library/Preferences/dev.happier.app.plist",
      "~/Library/Saved Application State/dev.happier.app.savedState",
      "~/Library/WebKit/dev.happier.app",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "happier-ui-desktop-#{os}-#{arch}-v#{version}.#{ext}", target: "Happier.AppImage"

    zap trash: [
      "~/.cache/dev.happier.app",
      "~/.config/dev.happier.app",
      "~/.local/share/dev.happier.app",
    ]
  end

  url "https://github.com/happier-dev/happier/releases/download/ui-desktop-v#{version}/happier-ui-desktop-#{os}-#{arch}-v#{version}.#{ext}"
  name "Happier"
  desc "Cross-device companion for coding agents"
  homepage "https://happier.dev/"

  livecheck do
    url "https://github.com/happier-dev/happier/releases/download/ui-desktop-stable/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
end
