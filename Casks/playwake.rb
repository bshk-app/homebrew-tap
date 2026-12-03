# typed: strict

cask "playwake" do
  version "0.4.4"
  sha256 "7cce39a70076f3736532b1371279a325edcc97289d60c5a00ecd4184c2b8f884"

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
