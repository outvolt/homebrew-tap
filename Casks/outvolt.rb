cask "outvolt" do
  version "1.0.14,23"
  sha256 "ae815b3cda8f329539ced6fdf168d4b01f4754a2e870a61706fca00ff2a635ea"

  url "https://outvolt.app/downloads/Outvolt-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Outvolt"
  desc "Archive utility with Quick Look previews, Finder actions and a two-pane browser"
  homepage "https://outvolt.app/"

  livecheck do
    url "https://outvolt.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Outvolt.app"
  binary "#{appdir}/Outvolt.app/Contents/Helpers/outvolt"

  uninstall launchctl: "app.outvolt.Outvolt.keep-compacted",
            quit:      "app.outvolt.Outvolt"

  zap trash: [
    "~/Library/Application Scripts/app.outvolt.Outvolt.FinderSync",
    "~/Library/Application Scripts/app.outvolt.Outvolt.QuickLookPreview",
    "~/Library/Application Support/Outvolt",
    "~/Library/Caches/app.outvolt.Outvolt",
    "~/Library/Containers/app.outvolt.Outvolt.FinderSync",
    "~/Library/Containers/app.outvolt.Outvolt.QuickLookPreview",
    "~/Library/HTTPStorages/app.outvolt.Outvolt",
    "~/Library/Preferences/app.outvolt.Outvolt.plist",
    "~/Library/Saved Application State/app.outvolt.Outvolt.savedState",
  ]
end
