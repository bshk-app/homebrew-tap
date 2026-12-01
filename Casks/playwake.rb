# typed: strict

cask "playwake" do
  version "0.4.0"
  sha256 "d88f3a04ee10c347404fa5aa2006b35aa150a688e965381366811d5c4731d34d"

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
