# MorganStanFree

A jailbreak tweak to bypass the "App Update Required" screen in the Morgan Stanley Mobile app.

## How It Works

When Morgan Stanley Mobile launches, it fetches `publiccontent/json/app.json` and compares its app version against the server's minimum supported version, stored in `shimVersion`. If the installed version is older, the app redirects to a separate forced-upgrade page.

MorganStanFree injects a small script into the app's WKWebView before the page loads. The script overrides `window.GlobalsFactory.version` to `99.99.99`, preventing the app-version comparison from triggering the update screen for lower minimum versions.

## Compatible Versions

The original version override was tested with Morgan Stanley Mobile **3.5.37** on **iOS 17.3.1** using Relaxin / RootHide.

Other app versions have not been tested. The tweak does not bypass the separate minimum-iOS check or restore server endpoints that have been retired.

## Installation

### From a .deb (Releases)

1. Download the latest `.deb` from [Releases](../../releases)
2. On RootHide / Relaxin, convert the rootless package with RootHide Patcher before installing
3. Transfer to your device and install with Filza or your package manager
4. Fully close and reopen Morgan Stanley Mobile

**Tweak injection must be enabled for Morgan Stanley.** Remove the app from Umbra / RootHide's blacklist; blacklisting prevents this tweak from loading. Remove the old MSUpgradeBypass test package before installing MorganStanFree.

### Building from source

Requires [Theos](https://theos.dev/docs/installation).

```bash
git clone https://github.com/liamschwie/MorganStanFree.git
cd MorganStanFree
make package
```

The `.deb` will be in the `packages/` directory. The default build targets **rootless** jailbreaks. To build a native RootHide package, use [RootHide's Theos fork](https://github.com/roothide/Developer) and run `make clean package THEOS_PACKAGE_SCHEME=roothide`.

## Technical Details

The tweak hooks one thing:

1. **`WKWebView initWithFrame:configuration:`** — Registers a main-frame `WKUserScript` at document start. The script intercepts assignments to `GlobalsFactory` and overrides its version property while preserving the other fields. Reused content controllers do not receive duplicate copies of the script.

There are no settings, timers, polling, runtime logs, or network-response hooks.

## Requirements

- Jailbroken iOS 15.6 or later with a working tweak loader
- A compatible version of Morgan Stanley Mobile installed
- Tweak injection enabled for `com.morganstanley.prod.ms-mobile`

The JavaScript behavior tests require Node.js: `node --test tests/version-override.test.cjs`.

## License

This project is made available under the [GNU GPLv3](LICENSE).
