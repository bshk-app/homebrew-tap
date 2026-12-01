# typed: strict

cask "playwake" do
  version "0.4.1"
  sha256 "cb25c4da30f68c06d767ac7ee91529fabb771bebb4a3d4c5a9838c3c11f17bf9"

  url "https://github.com/bshk-app/playwake/releases/download/v#{version}/Playwake-#{version}.dmg"
  name "Playwake"
  desc "Stream games from Xbox, Xbox Cloud Gaming, and your PC"
  homepage "https://github.com/bshk-app/playwake"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Playwake.app"

  uninstall quit: "app.bshk.playwake"

  zap trash: [
    "~/Library/Application Support/app.bshk.playwake",
    "~/Library/Caches/app.bshk.playwake",
    "~/Library/Preferences/app.bshk.playwake.plist",
  ]
end
