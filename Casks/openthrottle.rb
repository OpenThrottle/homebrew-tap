cask "openthrottle" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.21"
  sha256 arm:   "e9d664bd33f94b1521dc7aaaeafb96cda142dd8ecc8c87ad8df079c9c1aea901",
         intel: "979d689c570f382d585af3c219f959af91e89290f3acac47f948b0b5d3d22208"

  url "https://github.com/OpenThrottle/apex/releases/download/v#{version}/OpenThrottle-#{version}-macos-#{arch}.dmg"
  name "OpenThrottle"
  desc "Local home for coding agents: plans, tasks, chats and agent runs"
  homepage "https://github.com/OpenThrottle/apex"

  livecheck do
    url :url
    strategy :github_latest
  end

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
