cask "happier" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "darwin", linux: "linux"
  ext = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.2.29"
  sha256 arm:          "7f5fff075e30b7a53baa0b08e4fe80cb8c15dc071d3a370c73547e9b8a8c2f63",
         intel:        "cd3b108181e3bc968fbe6796a67559ec8f9b22dd43d10b45ceacca35e88e7ee5",
         x86_64_linux: "3954ff1d599346a6452c05c535f54fd4919b82e3602d59fe6928d6474b28cbed"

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
