cask "nesos" do
  version "0.21.0"
  sha256 "4808739b04e935d9359f51791fe4be91f1cd02bfd77adce0fa8b6199f46cab08"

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

  caveats <<~EOS
    Apple has not notarized Nesos yet, so macOS stops its first launch.
    Click Done, then open System Settings > Privacy & Security and click Open Anyway.
  EOS
end
