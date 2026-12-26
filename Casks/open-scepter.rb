cask "open-scepter" do
  version "1.6.2"
  sha256 "a7602b9b9a28a95d75f57faf4f159de6b41eae9c47bed55b13163f8dd9dce6e6"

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
    OpenScepter is Developer ID signed and has not been notarized by Apple.
    If macOS blocks the first launch, verify the source before choosing
    Open Anyway in System Settings > Privacy & Security.

    Uninstalling with --zap also removes settings, credentials and history.
  EOS
end
