cask "monoslice" do
  version "1.4.0"
  sha256 "48c0c06764d7db7b8cb6820238e68b9d44424e35adfc6f41ad05da7bd5bd8f17"

  url "https://github.com/shaman-rostov/MonoSlice/releases/download/v#{version}/MonoSlice-#{version}.dmg"
  name "MonoSlice"
  desc "Removes the unused CPU architecture from Universal apps to free disk space"
  homepage "https://shinkarenko.eu/projects/monoslice/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "MonoSlice.app"
  binary "#{appdir}/MonoSlice.app/Contents/MacOS/monoslice"

  zap trash: [
    "~/Library/Application Support/MonoSlice",
    "~/Library/Caches/com.monoslice.app",
    "~/Library/Caches/MonoSlice",
    "~/Library/HTTPStorages/com.monoslice.app",
    "~/Library/Preferences/com.monoslice.app.plist",
  ]
end
