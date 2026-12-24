cask "amphora" do
  version "0.1.64"
  sha256 "ae16350e7b25a132e3c5971fa31ab1e6b1db1ee16650f2aaf8a629a5071e4188"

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
