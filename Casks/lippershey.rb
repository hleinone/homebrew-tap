cask "lippershey" do
  version "0.1.0"
  sha256 "a87723d9aa96e86f51528c47933203fe45828bbd6bb5a225515887668c1c6c0b"

  url "https://github.com/hleinone/lippershey/releases/download/v#{version}/Lippershey-#{version}.zip"
  name "Lippershey"
  desc "Status-bar screen magnifier"
  homepage "https://github.com/hleinone/lippershey"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Lippershey.app"

  uninstall quit: "me.hleinone.Lippershey"
end
