cask "openthrottle" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.41"
  sha256 arm:   "0065cd455c1c11cea73c42e44a3939445cdf68a1fcf201d8d123beef294342e2",
         intel: "b0984d9c23fa0e74eb3ae523fc8e02e03ab29f267b04fe75794c954243aa430d"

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
