# inhzus/homebrew-tap

Homebrew casks for my macOS apps.

```sh
brew tap inhzus/tap
brew install --cask <name>
```

| App | Cask | Description | Requires |
| --- | --- | --- | --- |
| [Assetracker](https://github.com/inhzus/assetracker) | `assetracker` | Track Chinese stock, ETF and mutual fund holdings with live profit and loss | macOS 27+ |
| [Lyrics Pro](https://github.com/inhzus/lyrics-pro) | `lyrics-pro` | Synced lyrics with Cantonese and Hokkien pronunciation for Apple Music | macOS 26+, Apple silicon |
| [SwiftCast](https://github.com/inhzus/swiftcast) | `swiftcast` | Fast, native app launcher | macOS 26+ |
| [Swisswitch](https://github.com/inhzus/swisswitch) | `swisswitch` | Switch apps with Right Command + a letter | macOS 27+ |

Or install directly without tapping first, e.g. `brew install --cask inhzus/tap/swiftcast`.

Builds are not notarized yet; each cask clears the quarantine flag after install so Gatekeeper doesn't block the first launch.

Casks here are updated automatically by each project's release workflow.
