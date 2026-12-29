# Nesos and Amorce for Homebrew

## Nesos

Installs [Nesos](https://nesos.sacha-dev.me), the free, open source Dynamic Island for your Mac's notch.

```sh
brew install --cask 0xs4cha/nesos/nesos
```

It needs macOS 14 or later, on Apple silicon or Intel (Intel support is in beta).

Apple has not notarized Nesos yet, so macOS stops its first launch. Click **Done**, then open
**System Settings › Privacy & Security** and click **Open Anyway**.

Nesos then updates itself, from Settings › Updates. To remove it: `brew uninstall --cask nesos`,
with `--zap` to remove its settings too.

Problems with the app go to [its own repository](https://github.com/0xS4cha/nesos/issues).

## amorce-cli

Installs [amorce-cli](https://github.com/0xS4cha/amorce-cli), your Amorce to-do list from the terminal. The command is `amorce`.

```sh
brew install 0xs4cha/nesos/amorce-cli
```

## Updates

`Casks/nesos.rb` and `Formula/amorce-cli.rb` follow the releases of [Nesos](https://github.com/0xS4cha/nesos/releases) and
[amorce-cli](https://github.com/0xS4cha/amorce-cli/releases) by themselves, once a day.
