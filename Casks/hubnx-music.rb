cask "hubnx-music" do
  version "0.1.51"
  sha256 "b39542cbd87a3e1eaa6969df16c276c70e6494d462249c39908462d80a8affee"

  url "https://music.hubnx.com/download/hubnx-Music-#{version}-arm64.dmg"
  name "hubnx Music"
  desc "Full songs with vocals, made on your own computer"
  homepage "https://music.hubnx.com/"

  livecheck do
    url "https://music.hubnx.com/download/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "hubnx Music.app"

  zap trash: [
    "~/Library/Application Support/Songbrew",
    "~/Library/Caches/com.hubnx.music",
    "~/Library/Caches/com.hubnx.music.ShipIt",
    "~/Library/Caches/songbrew-updater",
    "~/Library/HTTPStorages/com.hubnx.music",
    "~/Library/Preferences/com.hubnx.music.plist",
    "~/Library/Saved Application State/com.hubnx.music.savedState",
  ]
end
