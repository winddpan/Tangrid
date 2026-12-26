cask "tangrid-app" do
  version "1.9.2"
  sha256 "9a6c4ddab0b7d504f8adc8655e0a779b676e6d2a309233ba27305e419f90e644"

  url "https://github.com/winddpan/Tangrid/releases/download/1.9.2/tangrid-1.9.2.zip"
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
