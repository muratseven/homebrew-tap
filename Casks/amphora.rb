cask "amphora" do
  version "0.1.62"
  sha256 "e3cbd59905e2d5b624f925b0972333f5717a94a10788a5fc03214d738b03d0c5"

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
