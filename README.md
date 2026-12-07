# Homebrew tap for Channel Studio

Channel Studio is a Mac app for planning, scripting and publishing YouTube videos.
It needs a Mac with Apple silicon and macOS 15 (Sequoia) or later.

## Install

```sh
brew install aliboushehri/tap/channel-studio
```

Then open Channel Studio from the Applications folder. The `studio` command is installed too.

## Updates

Channel Studio looks for a new version once a day when you open it, and asks before installing.
You can also choose Channel Studio > Check for Updates… at any time.
`brew upgrade --greedy channel-studio` works as well.

## Uninstall

```sh
brew uninstall channel-studio          # removes the app, keeps your channels and settings
brew uninstall --zap channel-studio    # also removes your channels, settings and caches
```

The cask in `Casks/channel-studio.rb` is written by the release script in the app's
source repository. Changes made here by hand are replaced at the next release.
