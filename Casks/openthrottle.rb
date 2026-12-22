cask "openthrottle" do
  version "0.1.3"
  sha256 "bcf21ae87ad878c5b5a2d739e713a1a78a5e3cb0a6ccc1c7ec9b9e2bbb36fdd1"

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
