cask "dango" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.64"
  sha256 arm:   "24032170303467a61c991bacb56b31a5a2b8eb6635fa48ddaede0885f2fbbfa1",
         intel: "044933e65a645832b62f127af8962d0d77c2997d8d914591b132d83c6ebe15a9"

  url "https://github.com/sventmueller/dango/releases/download/v#{version}/Dango-#{version}-#{arch}.dmg"
  name "Dango"
  desc "Editor for working with coding agents"
  homepage "https://github.com/sventmueller/dango"

  livecheck do
    url "https://github.com/sventmueller/dango/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Dango.app"

  zap trash: [
    "~/Library/Application Support/local.agentide",
    "~/Library/Caches/local.agentide",
    "~/Library/HTTPStorages/local.agentide",
    "~/Library/Logs/local.agentide",
    "~/Library/Preferences/local.agentide.plist",
    "~/Library/Saved Application State/local.agentide.savedState",
    "~/Library/WebKit/local.agentide",
  ]
end
