cask "ima" do
  version "2.7.0,5512"
  sha256 "cbc2ce79177b664c7a5a10d2860722036ff2a602637e307770254194168beae5"

  channel = "1018"
  url "https://app-dl.ima.qq.com/mac_channel/ima.copilot_universal_#{channel}_#{version.csv.first}_#{version.csv.second}.dmg"
  name "ima"
  name "腾讯 ima"
  desc "AI assistant for knowledge management and writing"
  homepage "https://ima.qq.com/"

  livecheck do
    url "https://ima.qq.com/cgi-bin/fe_config_proxy/get_rainbow_config", post_json: {
      group: "ima-download-config",
      key:   "download-config",
    }
    regex(/ima\.copilot_universal_#{channel}_(\d+(?:\.\d+)+_\d+)\.dmg/i)
    strategy :json do |json, regex|
      next if json["value"].blank?

      config = Homebrew::Livecheck::Strategy::Json.parse_json(json["value"])
      config.dig("official", "mac", "url")&.[](regex, 1)&.tr("_", ",")
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "ima.copilot.app"

  uninstall quit: [
    "com.tencent.imamac",
    "com.tencent.imamacviewer",
  ]

  zap trash: [
    "~/Library/Application Support/ima.copilot",
    "~/Library/Caches/com.tencent.imamac",
    "~/Library/Caches/ima.copilot",
    "~/Library/HTTPStorages/com.tencent.imamac",
    "~/Library/Preferences/com.tencent.imamac.plist",
    "~/Library/Saved Application State/com.tencent.imamac.savedState",
  ]
end
