# shaman-rostov/homebrew-tap

[Homebrew](https://brew.sh) casks for the Mac apps by Sergey Shinkarenko.

## Install

```bash
brew install --cask shaman-rostov/tap/viewr
brew install --cask shaman-rostov/tap/monoslice
```

| Cask | App |
| --- | --- |
| `viewr` | [Viewr](https://github.com/shaman-rostov/Viewr) — a free media viewer for the pictures, PDFs, text, video and audio in a folder |
| `monoslice` | [MonoSlice](https://github.com/shaman-rostov/MonoSlice) — frees disk space by removing the CPU architecture your Mac never runs from Universal apps; also links the `monoslice` command-line tool |

Every app is signed with an Apple Developer ID certificate and notarized by Apple, and downloaded from its GitHub Releases.

## Update and uninstall

```bash
brew upgrade --cask viewr
brew uninstall --cask viewr          # keeps settings
brew uninstall --zap --cask viewr    # also removes settings and recent folders
```

The same works for `monoslice`; `--zap` also removes its settings and optimization history.

If Homebrew refuses to load a cask from an untrusted tap, run `brew trust shaman-rostov/tap` first.

## Releasing

Each app's release script runs `./bump-cask.sh <cask> <version> <dmg>`, which sets the cask's version and SHA-256 and commits it. Push only after the GitHub release with that DMG is published.

Report problems with an app in its own repository: [Viewr](https://github.com/shaman-rostov/Viewr/issues), [MonoSlice](https://github.com/shaman-rostov/MonoSlice/issues).
