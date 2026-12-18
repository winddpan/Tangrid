cask "tangrid-app" do
  version "1.9.0"
  sha256 "62ccfeac2f235c1def200619987e88ccb04c88a027dd4dee9f6adcad0d98ebf0"

  url "https://github.com/winddpan/Tangrid/releases/download/1.9.0/tangrid-1.9.0.zip"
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
