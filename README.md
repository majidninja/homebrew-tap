# Homebrew tap

A [Homebrew](https://brew.sh) tap for my programs.

| Program | What it is |
|---|---|
| [Wharfterm](https://github.com/majidninja/wharfterm) | Terminal and remote-access client: SSH, SFTP, tunnels, RDP and VNC desktops, serial, Telnet and local shells |

## Install

```sh
brew install --cask majidninja/tap/wharfterm
```

Update later with `brew upgrade --cask wharfterm`.

Wharfterm is not signed with an Apple developer certificate yet, so macOS stops it
the first time. Allow it under **System Settings > Privacy & Security > Open
Anyway**, or run:

```sh
xattr -dr com.apple.quarantine /Applications/Wharfterm.app
```

The cask follows new releases by itself, once a day.
