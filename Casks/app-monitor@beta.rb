cask "app-monitor@beta" do
  version "1.1.0,2"
  sha256 "492c79daa03eca74fa13b45613d5d5f48d9b7993ec3ab5287f58a3563b5e9772"

  url "https://github.com/jcranokc/app-monitor/releases/download/v#{version.csv.first}-beta.#{version.csv.second}/App-Monitor-Beta.dmg"
  name "App Monitor Beta"
  desc "App usage, cleanup, update, and uninstall dashboard"
  homepage "https://github.com/jcranokc/app-monitor"

  livecheck do
    url "https://github.com/jcranokc/app-monitor"
    regex(/^v?(\d+(?:\.\d+)+)-beta[._-]?(\d+)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        "#{match[1]},#{match[2]}"
      end
    end
  end

  depends_on macos: :sonoma

  app "App Monitor.app"

  uninstall quit: "com.jacob.appmonitor"

  zap trash: [
    "~/Library/Application Support/App Monitor",
    "~/Library/Caches/com.jacob.appmonitor",
    "~/Library/HTTPStorages/com.jacob.appmonitor",
    "~/Library/Preferences/com.jacob.appmonitor.plist",
    "~/Library/Saved Application State/com.jacob.appmonitor.savedState",
  ]
end
