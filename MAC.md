# Realm Companion for Mac

## Mac beta 2.7.2-dev.8 · macOS 13 or later

**[Download for Apple silicon (M-series)](https://github.com/DadFlash/Realm-Companion-Releases/releases/download/mac-v2.7.2-dev.8/Realm-Companion-2.7.2-dev.8-Mac-arm64.zip)**

**[Download for Intel Macs](https://github.com/DadFlash/Realm-Companion-Releases/releases/download/mac-v2.7.2-dev.8/Realm-Companion-2.7.2-dev.8-Mac-x86_64.zip)**

[SHA-256 checksums](https://github.com/DadFlash/Realm-Companion-Releases/releases/download/mac-v2.7.2-dev.8/SHA256SUMS.txt) · [Windows version](https://github.com/DadFlash/Realm-Companion-Releases/releases/tag/v2.7.2-dev.7)

**First Mac beta.** Package integrity and the shared interface have been checked on Linux. Startup on macOS and interaction with the live game remain unverified. These apps are ad hoc signed and have no Apple notarization. macOS may block them.

Download the matching ZIP and checksums. In Terminal, type `shasum -a 256` followed by a space, drag in the ZIP and press Return. Compare all 64 characters with your file’s checksum. Stop if they differ. Only if you trust this verified copy, use **System Settings → Privacy & Security → Open Anyway** after the first launch attempt. Keep system security protections enabled.

Realm Companion runs alongside your installed copy of The Realm. It includes the five fantasy themes, Records, draggable tabs, Atlas, Academy, Workshop and the character and combat tools.

## Pick the right Mac

Open **Apple menu → About This Mac**. If you see **Chip** and an M-series name, choose Apple silicon. If you see **Processor** and Intel, choose Intel.

## Getting started

1. Quit any previous copy. Keep the old app and back up your data first. In Finder, use **Go → Go to Folder** and enter `~/Library/Application Support/RealmCompanion`.
2. Unzip the download, drag **Realm Companion.app** into Applications, then open it. No separate Python installation is required.
3. Click **Start the Realm** and select your installed game launcher once. Control-click the button to change it later. Pick your account and character in the game.
4. Try **Realm Database → New Player Academy**. Drag tabs to reorder them. Control-click a tab to restore the original order. Use **Command-F** to find controls.
5. To change Companion colors, open **Skins & Labels**, select a theme and click **Companion appearance only**. Game skins need an external, compatible DG or Res folder. Leave the game app bundle intact.

## Optional Room tracking and window labels

Use windowed mode. Click **Teach Room** and follow the countdown to mark the two corners of the visible Room text. Enter your character name, then click **Start OCR**. If prompted, allow Realm Companion under **System Settings → Privacy & Security → Screen & System Audio Recording** and reopen Companion. Recognition runs locally using Apple Vision. Keep the Room area visible.

## Feedback

Please report your macOS version, chip, Companion version and the steps that led to the problem. Keep account details, character names, logs and saved settings private.

[Windows downloads and instructions](README.md)
