# typed: strict

cask "playwake" do
  version "0.3.4"
  sha256 "f15721d353e5104d78be75cdd5f5a466e3a8b82190b032ca04d16c0719aac9e0"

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
