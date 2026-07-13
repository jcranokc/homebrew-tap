cask "app-monitor@beta" do
  version "1.2.0,5"
  sha256 "e8acfd6124d5a02ed9f118fdf60b14fd18769f06c9febce5c29a41fe2eee676f"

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
