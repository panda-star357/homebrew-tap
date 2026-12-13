# Poement Homebrew Tap

Homebrew Cask for [Poement · 片刻 · 诗](https://github.com/panda-star357/poement), a quiet offline poetry reader for the macOS desktop.

## Install

Homebrew 7 requires trusting this third-party tap once:

```bash
brew trust --cask panda-star357/tap/poement
brew install --cask panda-star357/tap/poement
```

## Upgrade

```bash
brew upgrade --cask poement
```

## Uninstall

```bash
brew uninstall --cask poement
```

Poement is ad-hoc signed and not notarized by Apple. If macOS blocks the first launch, open **System Settings → Privacy & Security** and choose **Open Anyway**. The main repository ships `SHA256SUMS.txt` for every release.

## Requirements

- macOS 14 Sonoma or later
- Apple Silicon or Intel
