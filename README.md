# RPG Life: the latest builds

**To put RPG Life on a phone, open [https://alborzsaadabadi-a11y.github.io/RPG_life-updates/](https://alborzsaadabadi-a11y.github.io/RPG_life-updates/) on it:** the steps for that
phone, and one button.

## Android: 21 Dec 01:23 UTC · d0b0f32

Goal trees: finish one and start another. A tidier General page, roomier hexagons, a new icon, a calmer start, and smaller Harley and Luna in the shop.

RPG Life on an Android phone finds a new build by itself and offers it in a pop-up:
tap **Update now** and it downloads and installs itself, no computer needed.

To install it by hand:

- [rpg-life.apk](https://raw.githubusercontent.com/alborzsaadabadi-a11y/RPG_life-updates/main/android/202612210123/rpg-life.apk) (most phones, 62.7 MB)
- [rpg-life-older-phones.apk](https://raw.githubusercontent.com/alborzsaadabadi-a11y/RPG_life-updates/main/android/202612210123/rpg-life-older-phones.apk) (older phones, 61.3 MB)

## iPhone: 21 Dec 01:28 UTC · d0b0f32

Goal trees: finish one and start another. A tidier General page, roomier hexagons, a new icon, a calmer start, and smaller Harley and Luna in the shop.

With **SideStore** (or AltStore) on the iPhone, RPG Life offers each new build in a pop-up:
tap **Update now** and SideStore downloads it and installs it, no computer needed.

By hand: [RPG-Life-iPhone.ipa](https://raw.githubusercontent.com/alborzsaadabadi-a11y/RPG_life-updates/main/ios/202612210128/RPG-Life-iPhone.ipa) (78.8 MB), installed from a
computer with Sideloadly and your Apple ID, or saved to Files on the iPhone and added in
SideStore or AltStore (My Apps, **+**).

## Windows: 21 Dec 01:29 UTC · d0b0f32

Goal trees: finish one and start another. A tidier General page, roomier hexagons, a new icon, a calmer start, and smaller Harley and Luna in the shop.

- [RPG-Life-Setup.exe](https://github.com/alborzsaadabadi-a11y/RPG_life-updates/releases/download/windows/RPG-Life-Setup.exe) (71.0 MB)
- [RPG-Life-Windows.zip](https://github.com/alborzsaadabadi-a11y/RPG_life-updates/releases/download/windows/RPG-Life-Windows.zip) (86.9 MB)

The page above says what to do with each.

## Mac: 21 Dec 01:29 UTC · d0b0f32

Goal trees: finish one and start another. A tidier General page, roomier hexagons, a new icon, a calmer start, and smaller Harley and Luna in the shop.

- [RPG-Life-Mac.zip](https://github.com/alborzsaadabadi-a11y/RPG_life-updates/releases/download/macos/RPG-Life-Mac.zip) (99.4 MB)

The page above says what to do with each.

## This repository

Builds only, the newest of each, one commit: `update.json` says which they are, and where
each file is, with its size and SHA-256. It is written by `tool/release/publish_update.py`
in the app's own repository, which is private. The iPhone, Mac and Windows apps are built
here, on GitHub's machines (`.github/workflows/`), from the commit `ios-build.txt` names; the
Mac's and Windows' downloads are this repository's releases.
