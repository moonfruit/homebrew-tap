cask "happier" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "darwin", linux: "linux"
  ext = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.2.25"
  sha256 arm:          "0029edfe2e9aed9d7753ec778079c0584c6295e77e4aba0e7899cd81ded988c7",
         intel:        "089c56e1f69020f75aa8acec26eb92e22c608260501f4215c17c14ebc9faa96c",
         x86_64_linux: "24ff3c7410714d45c3ebea336f1ff1bed6782d4023641199d7ec95d4b7c0f6ca"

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
