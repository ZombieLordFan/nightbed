# ModernWallpaper preferences rebuild (experimental)

This project is a *new preferences UI implementation*, not a conversion/decompilation of the original executable.

## Verified from the supplied DEB

- Preference bundle identifier: `com.ngntd.modernwallpaperprefs`
- Principal class: `MWPRootListController`
- Preference domain: `com.ngntd.modernwallpaper.settings`
- Darwin notification: `com.ngntd.modernwallpaper.settings/changed`
- Known preference keys: `NotificationCenterIOS16Enabled`, `ClockWidthScale`, `ClockColonGapMultiplier`
- Original package control architecture: `iphoneos-arm64`
- Original package contains `/var/jb` rootless paths.

## What this starter does

- Recreates a basic Settings preference controller with the three verified settings above.
- Preserves the original package ID and includes the original package's other files unchanged in `layout/`.
- Builds the replacement preference bundle for `arm64e` using Theos and packages it as rootless.

## Important limitations

- This is not a complete recreation of the original wallpaper-management screens or internal implementation.
- The requested `arm64e` output is experimental. A successful build does not prove that iOS 15.6 will load it; inspect the Mach-O architecture and test only after backing up the original package.
- The Theos workflow and private Preferences API usage may need adjustments if the build reports compiler errors.
- Do not install the resulting DEB until its contents are inspected and confirmed to preserve the original dylib, helper, resources, PreferenceLoader entry and correct bundle metadata.

## Build

Push this project to a GitHub repository. The included GitHub Actions workflow uses a macOS runner and Theos to build a rootless package. Download the workflow artifact after it completes.
