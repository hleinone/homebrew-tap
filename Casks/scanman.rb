cask "scanman" do
  version "0.3.0"
  sha256 "3a0a2690e46f7624f43811d9d976a42e9f037680638edd6474c35d69cea84a56"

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
