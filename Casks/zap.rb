cask "zap" do
  arch arm: "_aarch64"

  version "2.17.1"
  sha256 arm:   "0a5828978d422b50b3c7b6a1c605a149d7c72b7019b4a1390a68ab8757f387b8",
         intel: "c46cee2800a1889f955acc6fb699a94ebed7e1ab2ec064510487d316162226c0"

  url "https://github.com/zaproxy/zaproxy/releases/download/v#{version}/ZAP_#{version}#{arch}.dmg"
  name "Zed Attack Proxy"
  name "ZAP"
  desc "Free and open source web app scanner"
  homepage "https://www.zaproxy.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "ZAP.app"

  zap trash: [
    "~/Library/Application Support/ZAP",
    "~/Library/Preferences/org.zaproxy.zap.plist",
  ]

  caveats <<~EOS
    #{token} is not signed by an identified developer, so macOS Gatekeeper
    blocks its first launch after every install or upgrade. Either allow it in:
      System Settings → Privacy & Security → Open Anyway
    or remove the quarantine attribute:
      xattr -dr com.apple.quarantine "#{appdir}/ZAP.app"
  EOS
end
