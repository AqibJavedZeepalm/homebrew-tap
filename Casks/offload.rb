cask "offload" do
  version "2.2.10"
  sha256 "bf7c768cfd4ce80223f0aa924ce5f58a9398d9080aaad3b7dc3cfb277e1a98cd"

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
