<p align="center">
  <img src="icon.png" width="128" alt="MorganStanFree icon">
</p>

<h1 align="center">MorganStanFree</h1>

<p align="center">A jailbreak tweak to bypass the "App Update Required" screen in the Morgan Stanley Mobile app.</p>

<p align="center">
  <a href="https://github.com/liamschwie/MorganStanFree/releases"><img src="https://img.shields.io/github/v/release/liamschwie/MorganStanFree?include_prereleases&label=release&color=7c3aed" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/iOS-15.6%2B-7c3aed" alt="iOS 15.6+">
  <img src="https://img.shields.io/badge/jailbreak-rootful%20%7C%20rootless%20%7C%20roothide-7c3aed" alt="Rootful, rootless and RootHide">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPLv3-7c3aed" alt="GPLv3"></a>
</p>

## How It Works

When Morgan Stanley Mobile launches, it fetches `publiccontent/json/app.json` and compares its app version against the server's minimum supported version, stored in `shimVersion`. If the installed version is older, the app redirects to a separate forced-upgrade page.

MorganStanFree injects a small script into the app's WKWebView before the page loads. The script overrides `window.GlobalsFactory.version` to `99.99.99`, preventing the app-version comparison from triggering the update screen for lower minimum versions.

## Compatible Versions

The original version override was tested with Morgan Stanley Mobile **3.5.37** on **iOS 17.3.1** using Relaxin / RootHide.

Other app versions have not been tested. The tweak does not bypass the separate minimum-iOS check or restore server endpoints that have been retired.

## Installation

### From a .deb (Releases)

1. Download the package for your jailbreak from [Releases](https://github.com/liamschwie/MorganStanFree/releases):

   | Jailbreak | Package ends in |
   | --- | --- |
   | Rootless (Dopamine, palera1n) | `_iphoneos-arm64.deb` |
   | RootHide (Dopamine RootHide, Relaxin) | `_iphoneos-arm64e.deb` |
   | Rootful (unc0ver, checkra1n, palera1n rootful) | `_iphoneos-arm.deb` |

2. Install it with Sileo, Zebra, or Filza.
3. Fully close and reopen Morgan Stanley Mobile.

**Tweak injection must be enabled for Morgan Stanley.** Remove the app from your jailbreak's blacklist; blacklisting prevents this tweak from loading. Remove the old MSUpgradeBypass test package before installing MorganStanFree.

### Building from source

Requires [Theos](https://theos.dev/docs/installation). RootHide packages also need [RootHide Theos](https://github.com/roothide/theos).

```bash
git clone https://github.com/liamschwie/MorganStanFree.git
cd MorganStanFree
make package FINALPACKAGE=1    # rootless package in packages/
./scripts/build-release.sh     # rootful, rootless and RootHide packages in packages/
```

The JavaScript behavior tests require Node.js: `node --test tests/version-override.test.cjs`.

## Technical Details

The tweak hooks one thing:

1. **`WKWebView initWithFrame:configuration:`** — Registers a main-frame `WKUserScript` at document start. The script intercepts assignments to `GlobalsFactory` and overrides its version property while preserving the other fields. Reused content controllers do not receive duplicate copies of the script.

There are no settings, timers, polling, runtime logs, or network-response hooks.

## Requirements

- Jailbroken iOS 15.6 or later (rootful, rootless, or RootHide)
- A tweak injection platform such as ElleKit, Substitute, or Substrate
- A compatible version of Morgan Stanley Mobile
- Tweak injection enabled for `com.morganstanley.prod.ms-mobile`

## License

This project is made available under the [GNU GPLv3](LICENSE).

<sub>Made by [liamschwie](https://github.com/liamschwie) · [More tweaks](https://github.com/search?q=user%3Aliamschwie+topic%3Ajailbreak-tweak&type=repositories)</sub>
