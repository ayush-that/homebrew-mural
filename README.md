# homebrew-mural

A [Homebrew](https://brew.sh) tap for [Mural](https://github.com/ayush-that/wallpaper-app) — the native macOS live wallpaper engine.

## Install

```bash
brew install --cask ayush-that/mural/mural
```

That's it. The tap is auto-added on first install.

If you'd rather add the tap explicitly first:

```bash
brew tap ayush-that/mural
brew install --cask mural
```

## Upgrade

Mural ships with [Sparkle](https://sparkle-project.org) and checks for updates automatically. You can also upgrade through brew:

```bash
brew upgrade --cask mural
```

## Uninstall

```bash
brew uninstall --cask mural
```

The cask's `zap` block cleans up Application Support, caches, and preferences. If you want a full wipe:

```bash
brew uninstall --cask --zap mural
```

## Requirements

- macOS 14 (Sonoma) or later
- Apple Silicon or Intel

## Verify the download

The DMG is Developer-ID signed and notarised by Apple. You can verify after install:

```bash
spctl --assess --type install --verbose=4 /Applications/Mural.app
xcrun stapler validate /Applications/Mural.app
```

Both should report `accepted` / `worked`.
