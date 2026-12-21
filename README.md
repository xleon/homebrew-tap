# xleon/homebrew-tap

Homebrew formulae by xleon.

## Lastre

![Lastre: the popover and its expanded sections](https://raw.githubusercontent.com/xleon/Lastre/main/docs/images/overview.png)

A macOS menu bar app for developers: a system monitor, a cleaner for simulators, DerivedData and worktrees, and Claude subscription usage. See [xleon/Lastre](https://github.com/xleon/Lastre).

```sh
brew install xleon/tap/lastre
```

The formula builds the app from source on your Mac, so it needs Xcode 16.3 or later (the Command Line Tools alone aren't enough). `brew info lastre` shows how to add it to /Applications and open it at login.

`Formula/lastre.rb` is updated by the Release workflow in xleon/Lastre on every `v*` tag.
