# OpenThrottle Homebrew tap

The [Homebrew](https://brew.sh) tap for [OpenThrottle](https://github.com/OpenThrottle/apex).

## Install

```bash
brew install --cask openthrottle/tap/openthrottle
```

You need macOS 14 (Sonoma) or later, on an Apple silicon or Intel Mac. This installs `OpenThrottle.app`
and puts `ot` and `ot-mcp` on your PATH.

If you already installed the app from a DMG, quit it and add `--force` to replace it. Your data stays.

## Update

```bash
brew upgrade --cask openthrottle
```

This quits OpenThrottle and stops its background service, so let running agents finish first. If the app
was closed, open it afterwards to start the service again.

## Uninstall

In the app, open Settings → General → **Uninstall OpenThrottle…** to disconnect it from Claude Code and
Codex. Then run:

```bash
brew uninstall --cask openthrottle
```

Add `--zap` to also move OpenThrottle's data (`~/.openthrottle/apex`) and preferences to the Trash. Your
repositories and worktrees in `~/.openthrottle` are never touched.

## License

[Apache-2.0](LICENSE)
