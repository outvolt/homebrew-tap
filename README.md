# Outvolt for Homebrew

[Outvolt](https://outvolt.app/) opens, edits and compares archives on the Mac like ordinary folders, in a two-pane file manager, and frees disk space with APFS compression ([Compact](https://outvolt.app/compact)). macOS 14 or later, Apple silicon.

```sh
brew install outvolt/tap/outvolt
```

The first time, Homebrew may ask you to trust the tap ([why](https://docs.brew.sh/Tap-Trust)). This also installs the `outvolt` command line tool. Outvolt updates itself; `brew upgrade` follows it.

To remove it, settings and caches included:

```sh
brew uninstall --zap outvolt
```

Passwords and the account session stay in your keychain; see [outvolt.app/support](https://outvolt.app/support).

Questions and problems: [info@outvolt.app](mailto:info@outvolt.app).
