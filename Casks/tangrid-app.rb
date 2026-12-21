cask "tangrid-app" do
  version "1.9.1"
  sha256 "f68d34a34c56f6c83bc12ac6de59b97db14b0bff34b03d84e3acb3e6b1e43dbb"

  url "https://github.com/winddpan/Tangrid/releases/download/1.9.1/tangrid-1.9.1.zip"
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
