cask "happier" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "darwin", linux: "linux"
  ext = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.2.24"
  sha256 arm:          "9fefeb71c31ad175b998e1a0d69080e869236b13356195afc7f99583271cbf1e",
         intel:        "6b89ed6af1914f7af3346606fafdade570f9dbb806807ead9b2bdc121755ef5e",
         x86_64_linux: "90d879b9bfc1156aa71e5daf34c0ca40916cb92c6f194ec88190f1af5b2db0d5"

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
