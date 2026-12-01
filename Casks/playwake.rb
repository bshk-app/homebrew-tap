# typed: strict

cask "playwake" do
  version "0.3.3"
  sha256 "36bbd332e28e6e3c64780730e88cbb293fcc501d7dc808dc58442476abca5cda"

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
