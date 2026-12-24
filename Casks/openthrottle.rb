cask "openthrottle" do
  version "0.1.11"
  sha256 "4ec9cdd6c196fee97121ee4cc24541c4450ddaff0013a2e1a76a588fa0dbd597"

  url "https://github.com/OpenThrottle/apex/releases/download/v#{version}/OpenThrottle-#{version}-macos-arm64.dmg"
  name "OpenThrottle"
  desc "Local home for coding agents: plans, tasks, chats and agent runs"
  homepage "https://github.com/OpenThrottle/apex"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "OpenThrottle.app"
  binary "#{appdir}/OpenThrottle.app/Contents/MacOS/ot"
  binary "#{appdir}/OpenThrottle.app/Contents/MacOS/ot-mcp"

  uninstall launchctl: "ai.openthrottle.otd",
            quit:      "ai.openthrottle.apex.dioxus"

  # Only OpenThrottle's own data: ~/.openthrottle/repositories and worktrees hold the user's work.
  zap trash: [
    "~/.openthrottle/apex",
    "~/Library/Caches/ai.openthrottle.apex",
    "~/Library/Caches/ai.openthrottle.apex.dioxus",
    "~/Library/Preferences/ai.openthrottle.apex.dioxus.plist",
    "~/Library/WebKit/ai.openthrottle.apex.dioxus",
  ]

  caveats <<~EOS
    Before uninstalling, run Settings > General > Uninstall OpenThrottle in the app
    to disconnect it from Claude Code and Codex. Homebrew does not do that.
  EOS
end
