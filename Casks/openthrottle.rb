cask "openthrottle" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.43"
  sha256 arm:   "f1967e2a08102be35c7ae016bdee544693b7fdfbeab96b732e112f5def53f631",
         intel: "49c5ffb47dc74a241a6aaca1026feec21593d51642f76905d77d6dc6ee35a69d"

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
