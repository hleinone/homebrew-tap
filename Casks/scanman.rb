cask "scanman" do
  version "0.2.0"
  sha256 "89a82745209d6520818dab93c9bc25ce02b69009bc3cc0f88be2d67b18357981"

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
