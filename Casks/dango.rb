cask "dango" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.60"
  sha256 arm:   "0aa9674390c02db8f09782a20dcbb1212a2d86bfb807e29b1f1a80bebc0b7597",
         intel: "afb58ed21de52d56d0f20cf44dfd7a94d43df18517e3caa9387782bacf2f5f90"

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
