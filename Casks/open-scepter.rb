cask "open-scepter" do
  version "1.5.0"
  sha256 "52c2190c986a5886ac02702f8306e1f3f971c7109974808e3a4c3c4630367cf8"

  url "https://github.com/Devilsparta/OpenScepter/releases/download/v#{version}/OpenScepter-v#{version}-macos-arm64.zip"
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
    OpenScepter is ad-hoc signed and has not been notarized by Apple.
    If macOS blocks the first launch, verify the source before choosing
    Open Anyway in System Settings > Privacy & Security.

    Uninstalling with --zap also removes settings, credentials and history.
  EOS
end
