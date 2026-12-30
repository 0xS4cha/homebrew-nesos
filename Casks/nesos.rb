cask "nesos" do
  version "0.22.0"
  sha256 "25abd30c25344cc4ce45b05788fcb977b9c9c2ef8aca5d7ff6693b10373451db"

  url "https://github.com/0xS4cha/nesos/releases/download/v#{version}/Nesos-#{version}.dmg"
  name "Nesos"
  desc "Live island in the notch, for music, calls, timers and downloads"
  homepage "https://nesos.sacha-dev.me/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Nesos.app"
  binary "#{appdir}/Nesos.app/Contents/Helpers/nesos"

  uninstall quit: "app.nesos"

  zap trash: [
    "~/Library/Application Support/Nesos",
    "~/Library/Caches/app.nesos",
    "~/Library/HTTPStorages/app.nesos",
    "~/Library/Preferences/app.nesos.plist",
  ]
end
