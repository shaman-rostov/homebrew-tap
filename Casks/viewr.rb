cask "viewr" do
  version "1.0.0"
  sha256 "70c177ab8d3eecc645c1bb6e8c044352390f57f73aaaee875c6808e312d03088"

  url "https://github.com/shaman-rostov/Viewr/releases/download/v#{version}/Viewr-#{version}.dmg"
  name "Viewr"
  desc "Media viewer for the pictures, PDFs, text, video and audio in a folder"
  homepage "https://shinkarenko.eu/projects/viewr/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "Viewr.app"

  zap trash: "~/Library/Containers/com.shinkarenko.viewr"
end
