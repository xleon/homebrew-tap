# xleon/homebrew-tap

Homebrew formulae by xleon.

## Lastre

![Lastre: the popover and its expanded sections](https://raw.githubusercontent.com/xleon/Lastre/main/docs/images/overview.png)

A macOS menu bar app for developers: a system monitor, a cleaner for simulators, DerivedData and worktrees, and your AI subscription usage (Claude and Codex). See [xleon/Lastre](https://github.com/xleon/Lastre).

```sh
brew install xleon/tap/lastre
```

Requires macOS 15 Sequoia or later on Apple silicon. Homebrew downloads the app already built, so it doesn't need Xcode. `brew info lastre` shows how to add it to /Applications and open it at login.

The Release workflow in xleon/Lastre points `Formula/lastre.rb` at each new `v*` tag (its `url`, `sha256` and bottle); any other change to the formula is made here by hand.
