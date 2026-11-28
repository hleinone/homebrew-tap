cask "scanman" do
  version "0.1.0"
  sha256 "50c03327270d18e4fec2af057c36e61f17d06500f4e93b5faeb7738f8b7a6730"

  url "https://github.com/hleinone/scanman/releases/download/v#{version}/Scanman-#{version}.zip"
  name "Scanman"
  desc "Scan, check, order and OCR printed and handwritten documents"
  homepage "https://github.com/hleinone/scanman"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Scanman.app"

  uninstall quit: "me.hleinone.Scanman"

  zap trash: [
    "~/Library/Preferences/me.hleinone.Scanman.plist",
    "~/Library/Saved Application State/me.hleinone.Scanman.savedState",
  ]
end
