cask "lowspeak" do
  version "1.0.7"
  sha256 "a51bf2e9be0d4655e9472e08f3f4828c5ca9c07fcdf4a0791cb0d6d3e9db8b4c"

  url "https://github.com/sventmueller/lowspeak/releases/download/v#{version}/Lowspeak-#{version}.dmg"
  name "Lowspeak"
  desc "Menu bar dictation: hold fn, speak, release"
  homepage "https://github.com/sventmueller/lowspeak"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Lowspeak.app"

  # Application Support/Lowspeak may also hold a developer's local signing identity, so only Lowspeak's own files go.
  zap trash: [
        "~/Library/Application Support/Lowspeak/*.log*",
        "~/Library/Application Support/Lowspeak/Models",
        "~/Library/Caches/com.lowspeak.app",
        "~/Library/HTTPStorages/com.lowspeak.app",
        "~/Library/Preferences/com.lowspeak.app.plist",
      ],
      rmdir: "~/Library/Application Support/Lowspeak"
end
