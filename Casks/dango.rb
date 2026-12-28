cask "dango" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.61"
  sha256 arm:   "9fd65bf2e570388a4a87e4ad821afae885b29ba9959b37ffc947349d8ef7acf3",
         intel: "39bb96bd8a796754f1e300be7672b1a0c4da61b140622bb2dc5e601b04fbc016"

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
