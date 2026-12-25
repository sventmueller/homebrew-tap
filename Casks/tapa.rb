cask "tapa" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.36"
  sha256 arm:   "c27db7a187c53427a42a1bf92be987c1d9ee1847456fbf4ed402ffdc3d273e49",
         intel: "bf6a9f734ad4aa7d516412d569f1162293d6e08008f695086e19f098887f794a"

  url "https://github.com/sventmueller/tapa/releases/download/v#{version}/Tapa-#{version}-#{arch}.dmg"
  name "Tapa"
  desc "Fast, native terminal with workspaces and agents"
  homepage "https://github.com/sventmueller/tapa"

  livecheck do
    url "https://github.com/sventmueller/tapa/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Tapa.app"

  zap trash: [
    "~/Library/Application Scripts/com.muellermails.terminal.decoder",
    "~/Library/Application Support/com.muellermails.terminal",
    "~/Library/Caches/com.muellermails.terminal",
    "~/Library/Containers/com.muellermails.terminal.decoder",
    "~/Library/HTTPStorages/com.muellermails.terminal",
    "~/Library/HTTPStorages/com.muellermails.terminal.binarycookies",
    "~/Library/Logs/com.muellermails.terminal",
    "~/Library/Preferences/com.muellermails.terminal.plist",
    "~/Library/Saved Application State/com.muellermails.terminal.savedState",
    "~/Library/WebKit/com.muellermails.terminal",
  ]
end
