cask "scanman" do
  version "0.6.0"
  sha256 "f0a408ae01e5f50c721dc5ba72d84a5fc384dbf2274b69d60d4d8a10196f32c5"

  url "https://github.com/hleinone/scanman/releases/download/v#{version}/Scanman-#{version}.zip"
  name "Scanman"
  desc "Scan, check, order and OCR printed and handwritten documents"
  homepage "https://github.com/hleinone/scanman"

  # Only the application's own releases (tags v1.2.3), never the spelling helper's and
  # dictionary's (spell-helper-<n>, spell-data-<n>).
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  # Scanman updates itself too (Check for Updates…). `brew upgrade` then goes by the version of
  # the installed application, so it leaves one that has already updated itself alone.
  auto_updates true
  depends_on :macos

  app "Scanman.app"

  uninstall quit: "me.hleinone.Scanman"

  # The documents in ~/Documents/Scanman are the user's and stay. The Claude API key, if one
  # was saved, stays in the login keychain (service "Scanman", account "anthropic-api-key").
  zap trash: [
    "~/Library/Application Support/me.hleinone.Scanman",
    "~/Library/Caches/me.hleinone.Scanman",
    "~/Library/HTTPStorages/me.hleinone.Scanman",
    "~/Library/Preferences/me.hleinone.Scanman.plist",
    "~/Library/Saved Application State/me.hleinone.Scanman.savedState",
    "~/Library/WebKit/me.hleinone.Scanman",
  ]
end
