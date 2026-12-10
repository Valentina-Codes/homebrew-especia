cask "daywheel" do
  version "1.8.7"
  sha256 "cf21fbd716eb3c8504f7879a9eeeace4955f77c5c8d04bb14b9743ca5ac6dfc9"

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
