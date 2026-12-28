cask "amphora" do
  version "0.1.65"
  sha256 "e342edfeaa58e3681b0f549f1fd3c49a9c428bee213c4b3c8c1f7b793ec6dd31"

  url "https://amphoraformac.com/indir/Amphora-#{version}.dmg"
  name "Amphora"
  desc "Run Windows games from Steam, Epic Games, and GOG on Apple Silicon"
  homepage "https://amphoraformac.com/"

  livecheck do
    url "https://amphoraformac.com/indir/surum.json"
    strategy :json do |json|
      json["surum"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Amphora.app"

  zap trash: [
    "~/Library/Application Support/Amphora",
    "~/Library/Caches/Amphora",
    "~/Library/Caches/app.amphora.Amphora",
    "~/Library/HTTPStorages/app.amphora.Amphora",
    "~/Library/Preferences/app.amphora.Amphora.plist",
    "~/Library/Saved Application State/app.amphora.Amphora.savedState",
  ]
end
