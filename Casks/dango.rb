cask "dango" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.57"
  sha256 arm:   "0f53c55df87fcc661fc807c4d277b3b4d27dd098ccb9410ddf06fe090b921cc6",
         intel: "d127710a8999cc8d887a4fbf87f7c8d84a4d8937c3d5ccd5c40c84e66a4008d9"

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
