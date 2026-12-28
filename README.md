# homebrew-habiting

Official Homebrew tap for [habiting](https://github.com/srihas115/habiting) on macOS (`HabitingMac.app`, universal `arm64` + `x86_64`, macOS 14 Sonoma or newer).

## Install

```bash
brew install --cask srihas115/habiting/habiting
```

### First launch (ad-hoc signed build)

Until Developer ID signing & notarization are configured, clear the quarantine attribute once before opening:

```bash
xattr -dr com.apple.quarantine /Applications/HabitingMac.app
```

## Upgrade / Uninstall

```bash
brew upgrade --cask habiting
brew uninstall --cask habiting
```
