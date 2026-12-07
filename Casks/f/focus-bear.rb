cask "focus-bear" do
  version "3.36"
  sha256 :no_check

  url "https://downloads.focusbear.io/FocusBearSetupMac.dmg"
  name "Focus Bear"
  desc "Distraction blocker with habit routines and focus sessions"
  homepage "https://www.focusbear.io/"

  livecheck do
    url "https://downloads.focusbear.io/update/mac/new/latest-version.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :monterey

  app "Focus Bear.app"

  uninstall launchctl: "com.focusbear.focusbearhelper",
            quit:      [
              "com.App.EarnYourScreentime",
              "com.focusbear.focusbearhelper",
            ]

  zap trash: [
    "~/.focusbear",
    "~/Library/Application Support/com.App.EarnYourScreentime",
    "~/Library/Application Support/com.focusbear.focusbearhelper",
    "~/Library/Caches/com.App.EarnYourScreentime",
    "~/Library/Caches/com.focusbear.focusbearhelper",
    "~/Library/Group Containers/TCUD568B3U.group.com.focusbear.fbmac",
    "~/Library/HTTPStorages/com.App.EarnYourScreentime",
    "~/Library/HTTPStorages/com.App.EarnYourScreentime.binarycookies",
    "~/Library/HTTPStorages/com.focusbear.focusbearhelper",
    "~/Library/LaunchAgents/com.App.EarnYourScreentime.plist",
    "~/Library/Preferences/com.App.EarnYourScreentime.plist",
    "~/Library/Preferences/TCUD568B3U.group.com.focusbear.fbmac.plist",
    "~/Library/WebKit/com.App.EarnYourScreentime",
  ]
end
