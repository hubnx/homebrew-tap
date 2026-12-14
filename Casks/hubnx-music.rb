cask "hubnx-music" do
  version "0.1.52"
  sha256 "a5d081ebd7f52237c3947dcb4bef0c1273b4549f0e3e230b975f571c4584f6c1"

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
