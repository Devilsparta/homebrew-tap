cask "agent-curtain" do
  version "0.5.0"
  sha256 "9f88c329790f21de36f10f4e9027117d0126385cfd984c77c0c1e6ab23e1483b"

  url "https://github.com/Devilsparta/AgentCurtain/releases/download/v#{version}/AgentCurtain-#{version}-macos-arm64.dmg"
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
    AgentCurtain is Developer ID signed and has not been notarized by Apple.
    If macOS blocks the first launch, verify the source before choosing
    Open Anyway in System Settings > Privacy & Security.

    Prompt alerts are read-only and redacted by default. Closed-lid protection
    is off by default. If you install its optional helper, use the menu to
    uninstall the helper before removing the app.

    While the full curtain is active, visual snooping, stray input, ⌘Tab and
    ⌥⌘Esc are blocked, and local exit requests native macOS lock first.
    The macOS session stays unlocked for AX/CDP/CLI agents; press ⌃⌘Q
    (Control-Command-Q) anytime to lock macOS directly.
  EOS
end
