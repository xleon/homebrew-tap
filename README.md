# xleon/homebrew-tap

Homebrew formulae by xleon.

## Lastre

![Lastre: the popover and its expanded sections](https://raw.githubusercontent.com/xleon/Lastre/main/docs/images/overview.png)

A macOS menu bar app for developers: a system monitor, a cleaner for simulators, DerivedData and worktrees, and your AI subscription usage (Claude and Codex). See [xleon/Lastre](https://github.com/xleon/Lastre).

```sh
brew install xleon/tap/lastre
```

Requires macOS 14 Sonoma or later. The formula builds the app from source on your Mac, so it needs Xcode 26 or later (the Command Line Tools alone aren't enough). `brew info lastre` shows how to add it to /Applications and open it at login.

The Release workflow in xleon/Lastre points `Formula/lastre.rb` at each new `v*` tag (its `url` and `sha256`); any other change to the formula is made here by hand.
