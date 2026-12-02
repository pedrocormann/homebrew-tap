cask "lerolero" do
  version "0.3.8"
  sha256 "f5223ad00f5a84f8b5becb08f13e9fd9494dc02920b5858ccee5052be83d2c97"

  url "https://app.unflat.studio/lerolero/tauri/LeroLero-#{version}.dmg"
  name "LeroLero"
  desc "Voice dictation for Brazilian Portuguese"
  homepage "https://lero.studio/lerolero"

  livecheck do
    url "https://app.unflat.studio/lerolero/tauri/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "LeroLero.app"

  uninstall quit: "studio.unflat.lerolero.desktop"

  zap trash: [
    "~/Library/Application Support/LeroLero",
    "~/Library/Application Support/studio.unflat.lerolero.desktop",
    "~/Library/Caches/lerolero-engine",
    "~/Library/Caches/studio.unflat.lerolero.desktop",
    "~/Library/HTTPStorages/lerolero-engine",
    "~/Library/HTTPStorages/studio.unflat.lerolero.desktop",
    "~/Library/Logs/LeroLero",
    "~/Library/Preferences/studio.unflat.lerolero.plist",
    "~/Library/WebKit/studio.unflat.lerolero.desktop",
  ]
end
