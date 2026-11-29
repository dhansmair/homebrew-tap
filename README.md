# homebrew-tap

The Homebrew tap for [erwin](https://github.com/dhansmair/erwin), a tiling window manager for macOS.

```sh
brew install --HEAD dhansmair/tap/erwin
erwin start
```

Until the first release under the name erwin, `erwin` builds `main` only, so it needs `--HEAD`. After that, `erwin` is the latest release. `erwin@<version>` stays at one release
(`brew install dhansmair/tap/erwin@0.5.0`); it is keg-only, so `brew link --force erwin@0.5.0` puts
it on the `PATH`, after `brew unlink erwin` if that is installed. `--HEAD` builds `main`.

The formulae build from source and need the Xcode Command Line Tools with Swift 6
(`xcode-select --install`). erwin's release workflow updates them for every release.
