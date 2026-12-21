cask "agent-curtain" do
  version "0.4.0"
  sha256 "13769b276f526f6df69629cc31ab420c36f472f9bc7731b46d782dd8ef2eb084"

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

    The curtain provides visual privacy only. Your Mac remains unlocked.
    Press ⌃⌘Q (Control-Command-Q) to lock macOS before stepping away.
  EOS
end
