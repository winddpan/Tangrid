cask "tangrid-app" do
  version "1.9.3"
  sha256 "e767e85b73f8618051a1f55c9296a60db505a2532707ddae336fb80b0e7b6bed"

  url "https://github.com/winddpan/Tangrid/releases/download/1.9.3/tangrid-1.9.3.zip"
  name "Tangrid"
  desc "Window manager with snapping, tiling, Window Switcher, Dock previews, Workspace"
  homepage "https://github.com/winddpan/Tangrid"

  livecheck do
    url "https://api.tangrid.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Tangrid.app"

  zap trash: [
    "~/Library/Application Support/Tangrid",
    "~/Library/Caches/Tangrid",
    "~/Library/Preferences/com.wrapper.Tangrid.plist",
  ]
end
