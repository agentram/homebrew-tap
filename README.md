# Packages of XrayKeeper

Homebrew and Scoop packages for [XrayKeeper](https://github.com/agentram/xraykeeper) and
[XrayKeeper Desk](https://github.com/agentram/xraykeeper-desk). They install the files of the releases and check
their checksums.

## macOS and Linux

```sh
brew install agentram/tap/xraykeeper
```

The desktop app, macOS only:

```sh
brew install --cask agentram/tap/xraykeeper-desk
```

The app is not notarized by Apple. After the first start open **System Settings → Privacy & Security** and
select **Open Anyway**.

## Windows

```powershell
scoop bucket add xraykeeper https://github.com/agentram/homebrew-tap
scoop install xraykeeper
scoop install xraykeeper-desk
```

## Update

`brew upgrade` or `scoop update *`. Then see which servers are behind: `xraykeeper update`. Update the command
line and Desk together, because they share the folder `~/.xraykeeper`.

The packages follow new releases by themselves within a day. Report problems in
[XrayKeeper](https://github.com/agentram/xraykeeper/issues).
