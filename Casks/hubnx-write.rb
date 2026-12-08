cask "hubnx-write" do
  version "0.2.2"
  sha256 "97912928f5f87eb377bb054429c9ec8b7cc51c6981521c6a6f2722e8b53dca2a"

  url "https://media.hubnx.com/desktop/#{version}/hubnx-Write-#{version}.dmg"
  name "hubnx Write"
  desc "Free Markdown editor for the desktop that publishes to Hub Nexus"
  homepage "https://www.hubnx.com/apps"

  livecheck do
    url "https://www.hubnx.com/api/desktop/update?target=darwin&arch=aarch64&version=0.0.0"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "hubnx Write.app"

  zap trash: [
    "~/Library/Application Support/com.hubnx.write",
    "~/Library/Caches/com.hubnx.write",
    "~/Library/Preferences/com.hubnx.write.plist",
    "~/Library/Saved Application State/com.hubnx.write.savedState",
    "~/Library/WebKit/com.hubnx.write",
  ]
end
