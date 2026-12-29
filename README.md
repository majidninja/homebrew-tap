# Homebrew tap

A [Homebrew](https://brew.sh) tap for my programs.

| Program | What it is |
|---|---|
| [Marsa](https://github.com/majidninja/marsa) | Terminal and remote-access client: SSH, SFTP, tunnels, RDP and VNC desktops, serial, Telnet and local shells |

## Install

```sh
brew install --cask majidninja/tap/marsa
```

Update later with `brew upgrade --cask marsa`.

Marsa is not signed with an Apple developer certificate yet, so macOS stops it
the first time. Allow it under **System Settings > Privacy & Security > Open
Anyway**, or run:

```sh
xattr -dr com.apple.quarantine /Applications/Marsa.app
```

The cask follows new releases by itself, once a day.
