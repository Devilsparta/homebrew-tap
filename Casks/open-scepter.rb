cask "open-scepter" do
  version "1.6.3"
  sha256 "dcf164da59ae64dbfc7228d1071425a2fbc939d028a220a230ee349875acbba8"

  url "https://github.com/Devilsparta/OpenScepter/releases/download/v#{version}/OpenScepter-v#{version}-macos-arm64.dmg"
  name "OpenScepter"
  desc "Menu bar tool for dictation, editing and switching windows"
  homepage "https://github.com/Devilsparta/OpenScepter"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "OpenScepter.app"

  uninstall quit: "com.openscepter.app"

  zap trash: [
    "~/Library/Application Support/OpenScepter",
    "~/Library/Preferences/com.openscepter.app.plist",
  ]

  caveats <<~EOS
    OpenScepter is Developer ID signed and notarized by Apple.

    Uninstalling with --zap also removes settings, credentials and history.
  EOS
end
