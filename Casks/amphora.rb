cask "amphora" do
  version "0.1.61"
  sha256 "9b94cb00f58175e4a70d9a740c62014c9916ff13c891beabe94bfe769c92fa70"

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
