# PresentInk tools

Run commands from the project root, which contains `PresentInk.xcodeproj`.

## Build

```sh
./Tools/build.sh mac
./Tools/build.sh ipad
./Tools/build.sh simulator
```

Use Xcode 27.2 and install its macOS/iPadOS 27 SDKs. Put your team ID into `Config/Signing.local.xcconfig` first, see the root README. Both the Mac app and Shortcuts extension need the same team and compatible Keychain entitlements. Physical iPad installation also requires device pairing and Developer Mode.

Optional: `DEVELOPMENT_TEAM=YOUR_TEAM_ID ./Tools/build.sh mac` or `CONFIGURATION=Release ./Tools/build.sh mac`. Products are in `build/<mode>/Build/Products`. These commands do not install, launch, or notarize apps. In Xcode use **PresentInkMac → My Mac** or **PresentInkCompanion → your iPad**, then Command–R.

## Test

```sh
swift test --package-path Packages/PresentInkCore
swift test --package-path Packages/PresentInkLink
```

## TestFlight

```sh
./Tools/testflight.sh
./Tools/testflight.sh --upload
```

Without an option it archives and packages both apps and sends nothing. Xcode may create missing profiles in your developer account. `--upload` needs a clean working copy: it runs the tests, raises the build number, sends both apps to App Store Connect and commits the number. The version is `MARKETING_VERSION` and the build number `CURRENT_PROJECT_VERSION` in the Xcode project; the Info.plist files take both from there. `SharedUI/PrivacyInfo.xcprivacy` lists the system interfaces Apple wants a reason for; update it when you use another one.

## Regenerate help

```sh
python3 Tools/render_help.py
```

This renders `Docs/Anleitung.md` and `Docs/UserGuide.md` to offline HTML. Rebuild the Mac app to embed changes.

## Where to make changes

| Change | Location |
|---|---|
| Mac drawer | `Apps/macOS/MacToolDrawer.swift` |
| Mac menus and shortcuts | `Apps/macOS/MacMenus.swift`, `MacAppDelegate.swift` |
| Mac drawing/settings | `MacCanvasView.swift`, `MacSession.swift`, `MacDrawingSettingsView.swift` |
| iPad UI/input | `Apps/iPadOS/ToolDrawerView.swift`, `CompanionView.swift`, `PencilCanvasView.swift` |
| Shared model/geometry/settings | `Packages/PresentInkCore/Sources/PresentInkCore` |
| Pairing, TLS, protocol | `Packages/PresentInkLink/Sources/PresentInkLink` |
| UI translations | `PresentInkCore/Resources/Localizable.xcstrings`, `SharedUI/InfoPlist.xcstrings` and `SharedUI/AppShortcuts.xcstrings` |
| Shortcuts / AppleScript | `PresentInkIntents.swift`, `ShortcutEntities.swift`, `PresentInk.sdef`, `AppleScriptSupport.swift`, `MacAutomation.swift` |
| Documentation | `Docs/UserGuide.md` (English), `Docs/Anleitung.md` (German) |

Back up your work before editing. Add new Swift files to the correct Xcode target or local package. Do not edit generated build products. Keep bundle IDs, Keychain groups, and extension identity consistent when creating a fork. Protocol changes need both apps updated. Keep stored IDs/profile names separate from translated labels. Update versions and build evidence for a release, then build and test relevant functionality. Annotation sessions are not persisted; do not close a running app with important drawings merely to update it.

See the root [README](../README.md) for detailed setup, architecture, and licensing.
