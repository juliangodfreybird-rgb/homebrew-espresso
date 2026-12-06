cask "espresso" do
  version "1.0"
  sha256 "8ee542b61cd92def478d50faa13bd086928224ee55b428821a512ef6980e164d"

  url "https://github.com/juliangodfreybird-rgb/Espresso/releases/download/v#{version}/Espresso-#{version}.zip"
  name "Espresso"
  desc "Menu bar app that keeps your Mac awake"
  homepage "https://github.com/juliangodfreybird-rgb/Espresso"

  depends_on macos: ">= :ventura"

  app "Espresso.app"

  # Espresso isn't notarized by Apple, so clear the download flag that would make macOS block it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Espresso.app"]
  end

  uninstall quit: "com.espresso.app"

  zap trash: "~/Library/Preferences/com.espresso.app.plist"
end
