cask "hubnx-music" do
  version "0.1.49"
  sha256 "c501cab1a76244f113d74a154691f849faa3d61aba1b5426ffdf2c3909e70c1e"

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
