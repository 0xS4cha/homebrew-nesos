cask "nesos" do
  version "0.22.1"
  sha256 "3d06a11eafe8bf6ec3d0e6f5c1d987fcab7da0483451b95efdd7f0b94ab789d7"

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
