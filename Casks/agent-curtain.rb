cask "agent-curtain" do
  version "0.5.1"
  sha256 "01ee894ae65ac652477f4a8740fe990da06ef12c57fecba3f844d89292a3a730"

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
    AgentCurtain is Developer ID signed and notarized by Apple.

    Prompt alerts are read-only and redacted by default. Closed-lid protection
    is off by default. If you install its optional helper, use the menu to
    uninstall the helper before removing the app.

    While the full curtain is active, visual snooping, stray input, ⌘Tab and
    ⌥⌘Esc are blocked, and local exit requests native macOS lock first.
    The macOS session stays unlocked for AX/CDP/CLI agents; press ⌃⌘Q
    (Control-Command-Q) anytime to lock macOS directly.
  EOS
end
