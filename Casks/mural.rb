cask "mural" do
  version "1.0.1"
  sha256 "bb28fa1ea287a0f5c2a254cfb5a6120504d75f90dffe85ac710edd284627a446"

  url "https://github.com/ayush-that/wallpaper-app/releases/download/v#{version}/Mural-#{version}.dmg",
      verified: "github.com/ayush-that/wallpaper-app/"
  name "Mural"
  desc "Native macOS live wallpaper engine"
  homepage "https://github.com/ayush-that/wallpaper-app"

  livecheck do
    url "https://ayush-that.github.io/wallpaper-app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Mural.app"

  zap trash: [
    "~/Library/Application Support/Mural",
    "~/Library/Caches/app.mural.Mural",
    "~/Library/Preferences/app.mural.Mural.plist",
    "~/Library/Saved Application State/app.mural.Mural.savedState",
  ]
end
