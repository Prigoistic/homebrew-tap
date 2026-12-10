cask "starling" do
  version "0.1.0"
  sha256 "80b61f193a111210c99c25d0a52df66763341abd2fe827a22a101119524f0c3d"

  url "https://github.com/Prigoistic/starling/releases/download/v#{version}/Starling.dmg"
  name "Starling"
  desc "Shows what Spotify or Apple Music is playing in the notch"
  homepage "https://github.com/Prigoistic/starling"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Starling.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Starling.app"]
  end

  uninstall quit: "app.starling.mac"

  zap trash: "~/Library/Preferences/app.starling.mac.plist"
end
