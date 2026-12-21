cask "scrollwise" do
  version "2.0.5"
  sha256 "f754fb85ba32f859bcd755f04c4e9ac39b7557f08c38a87e8c66b72a9fe7169f"

  url "https://github.com/AqibJavedZeepalm/mac-apps/releases/download/scrollwise-#{version}/Scrollwise-#{version}.zip"
  name "Scrollwise"
  desc "Natural scrolling on the trackpad, classic scrolling on a mouse"
  homepage "https://aqibjaved.dev/apps/scrollwise/"

  livecheck do
    url "https://aqibjaved.dev/apps/scrollwise/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Scrollwise.app"

  uninstall quit: "com.aqibjaved.scrollwise"

  zap trash: [
    "~/Library/Caches/com.aqibjaved.scrollwise",
    "~/Library/HTTPStorages/com.aqibjaved.scrollwise",
    "~/Library/Preferences/com.aqibjaved.scrollwise.plist",
    "~/Library/Saved Application State/com.aqibjaved.scrollwise.savedState",
  ]
end
