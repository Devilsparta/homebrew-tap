cask "agent-curtain" do
  version "0.4.2"
  sha256 "4daa9f18d6cfeba0d835669bf66352e10bf2b64a0acadfc7a1cc7328787b09ab"

  url "https://github.com/Devilsparta/AgentCurtain/releases/download/v#{version}/AgentCurtain-v#{version}-macos-arm64.dmg"
  name "AgentCurtain"
  desc "3D privacy curtain for AI desktop automation"
  homepage "https://github.com/Devilsparta/AgentCurtain"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "AgentCurtain.app"
  binary "#{appdir}/AgentCurtain.app/Contents/MacOS/agent-curtain"
  binary "#{appdir}/AgentCurtain.app/Contents/MacOS/agent-curtain", target: "curtain"

  uninstall quit: "dev.agentcurtain.app"

  zap trash: [
    "~/.agent-curtain/run",
    "~/.config/agent-curtain",
    "~/Library/Preferences/dev.agentcurtain.app.plist",
  ]

  caveats <<~EOS
    AgentCurtain is ad-hoc signed and has not been notarized by Apple.
    If macOS blocks the first launch, verify the source before choosing
    Open Anyway in System Settings > Privacy & Security.

    While the full curtain is active, visual snooping, stray input, ⌘Tab and
    ⌥⌘Esc are blocked, and local exit requests native macOS lock first.
    The macOS session stays unlocked for AX/CDP/CLI agents; press ⌃⌘Q
    (Control-Command-Q) anytime to lock macOS directly.
  EOS
end
