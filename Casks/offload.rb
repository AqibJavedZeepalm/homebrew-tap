cask "offload" do
  version "2.2.7"
  sha256 "17b9400b5c78510abe1657d669ce5b4ed7ad8c8ffcc32d8c45cce782f1d5fadd"

  url "https://github.com/AqibJavedZeepalm/mac-apps/releases/download/offload-#{version}/Offload-#{version}.zip"
  name "Offload"
  desc "Move apps and their data to an external drive and keep them working"
  homepage "https://aqibjaved.dev/apps/offload/"

  livecheck do
    url "https://aqibjaved.dev/apps/offload/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Offload.app"

  uninstall quit: "com.aqibjaved.offload"

  # Only Offload's own files on this Mac. What it moved stays on the drive, linked from where it was.
  zap trash: [
    "~/Library/Application Support/Offload",
    "~/Library/Caches/com.aqibjaved.offload",
    "~/Library/HTTPStorages/com.aqibjaved.offload",
    "~/Library/Preferences/com.aqibjaved.offload.plist",
    "~/Library/Saved Application State/com.aqibjaved.offload.savedState",
  ]
end
