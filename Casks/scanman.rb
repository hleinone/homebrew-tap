cask "scanman" do
  version "0.3.1"
  sha256 "2d6a9a9952a038c774510567b3d7ffbe68e6f6d9bb308294f0e42c1bad213689"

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
