cask "tangrid-app" do
  version "1.8.0"
  sha256 "f70a6a5299b0403ef5b82961ef8db9a735525870eb29b4457462b4bcfb4d86f0"

  url "https://github.com/winddpan/Tangrid/releases/download/1.8.0/tangrid-1.8.0.zip"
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
