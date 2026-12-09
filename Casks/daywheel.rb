cask "daywheel" do
  version "1.8.4"
  sha256 "c5f973b818fbe906014d6e629ea43e5e70a537c6fcfa0b94aa0d30d7568acf70"

  url "https://www.getdaywheel.com/DayWheel-#{version}.dmg"
  name "DayWheel"
  desc "Menu bar wheel of the time spent in each app and website"
  homepage "https://www.getdaywheel.com/"

  livecheck do
    url "https://www.getdaywheel.com/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "DayWheel.app"

  uninstall quit: "app.especia.DayWheel"

  zap trash: [
    "~/Library/Application Support/DayWheel",
    "~/Library/Caches/app.especia.DayWheel",
    "~/Library/HTTPStorages/app.especia.DayWheel",
    "~/Library/Preferences/app.especia.DayWheel.plist",
  ]
end
