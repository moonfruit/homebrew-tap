cask "happier" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "darwin", linux: "linux"
  ext = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.2.26"
  sha256 arm:          "1b302be1d3e2f697a378bf7302d37a087f35f1fc001c8d9dd5db63acdbc1a9e5",
         intel:        "899bc3ed22eb4ebe1820da315059dd27d84802621b35fd3af3745105f78a5408",
         x86_64_linux: "e8b23be9b159d89df1e5d71380fb3a23596bcccbd10d17f858e50f8ed392350f"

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
