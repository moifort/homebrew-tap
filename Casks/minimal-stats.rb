# The token is minimal-stats, not stats: homebrew/cask's `stats` (exelban)
# installs another app also named Stats.app.
cask "minimal-stats" do
  version "1.12.4"
  sha256 "9e649c659578290ca52f67e6c762cf379add5265f275b0c9eb8aa7ea1a45b3df"

  url "https://github.com/moifort/minimal-stats/releases/download/v#{version}/Stats.dmg"
  name "Stats"
  desc "Menu bar CPU, network, memory and disk charts"
  homepage "https://stats.polyforms.co/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself; `brew upgrade` leaves it alone unless --greedy.
  auto_updates true
  conflicts_with cask: "stats"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Stats.app"

  uninstall quit: "com.polyforms.stats"

  zap trash: [
    "~/Library/Preferences/com.polyforms.stats.plist",
    "~/Library/Preferences/com.stats.menubar.plist",
  ]
end
