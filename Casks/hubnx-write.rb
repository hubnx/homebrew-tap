cask "hubnx-write" do
  version "0.2.1"
  sha256 "a754068461bb8a29863259756013188cd1c2f14d9450259e6ee44941a7cb11f3"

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
