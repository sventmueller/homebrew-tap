cask "dango" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.62"
  sha256 arm:   "1135aa68fc29f5b9fe7dd69b1f9e41e4f56f380a8b1385327e00b8573823f07e",
         intel: "eab1ab53ca7242aa2c4c98e56c7133f954051950f7dda96ad5b97441c7cd3802"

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
