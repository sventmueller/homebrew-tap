cask "dango" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.58"
  sha256 arm:   "8c481f5620bc31cf783d9a06d7b885225b944a728860e33af744ee0a6055016f",
         intel: "bca43089932ee74ad78a1c4fe771e8b8aea8dc00211ce80ce4ec776ddff57ac8"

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
