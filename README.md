<p align="center">
  <img src="Docs/images/icon.png" width="128" alt="PresentInk icon">
</p>

<h1 align="center">PresentInk</h1>

<p align="center">
  Show what you mean: draw over anything on your Mac, with the keyboard and trackpad or with Apple Pencil on an iPad.<br>
  <a href="README.de.md">Deutsch</a>
</p>

---

<p align="center">
  <img src="Docs/images/en/mac.png" width="820" alt="A slide with a highlighted title, an arrow, a circle and a label drawn by PresentInk, and the tool drawer at the bottom">
</p>

PresentInk puts a transparent layer over a presentation, a website or a software demo. You draw on it while the content underneath stays unchanged. With the companion app, you draw on the iPad and see the Mac's screen there.

The app is in development (version 0.9.2). There is no ready-made download; you can build it yourself. More at [presentink.ileif.de](https://presentink.ileif.de/en/).

## Features

- **Tools.** Pen, highlighter, line, arrow, rectangle, ellipse, text, and an eraser for whole strokes. Holding Shift constrains proportions and angles.
- **Edit directly.** Drag a drawing to move it, its ends or edges to change it, its corners to rotate it. There is no selection mode, and every step can be undone.
- **Draw or operate.** Control–Option–A switches between drawing and operating the app underneath. The annotations stay visible.
- **A small drawer.** Tools, colors and widths within reach. It can be minimized or hidden completely.
- **iPad companion.** Draw with Apple Pencil or finger over an encrypted connection in your local network, if you like with a live picture of the Mac's screen.
- **Change slides.** Arrows on the Mac and iPad move through Keynote and PowerPoint and clear the annotations.
- **Settings and profiles.** Colors, widths, opacity and Pencil pressure, for example for light and dark slides.
- **Automation.** Actions for Apple's Shortcuts app and an AppleScript dictionary.
- **Two languages.** The interface and the offline help are in English and German.

<p align="center">
  <img src="Docs/images/en/ipad.png" width="720" alt="The companion app on the iPad with the picture of the Mac's screen, the annotations and the tool drawer">
</p>

The slide and all numbers in the pictures are invented.

The **[user guide](Docs/UserGuide.md)** explains how everything works.

## Known limits

- **LibreOffice Impress in full screen does not work.** The drawer and annotations can stay invisible over the slide show.
- Keynote has been tried in full screen. Test other apps and displays before a talk.
- Annotations are not saved. They are gone when the app quits.
- One display and one iPad at a time. PresentInk does not notice slide changes made outside of it.

## Requirements

- macOS 27 or later; for the companion an iPad with iPadOS 27 or later, ideally with an Apple Pencil
- To build: Xcode 27.2 and an Apple ID for signing. With a free Apple ID, the apps stop launching after 7 days and have to be installed again from Xcode.

## Building

Get the source code and create `Config/Signing.local.xcconfig` (ignored by Git) with your team ID:

```
DEVELOPMENT_TEAM = YOURTEAMID
```

Then open `PresentInk.xcodeproj`, choose a scheme and **Product ▸ Run** (⌘R):

| App | Scheme | Destination |
|---|---|---|
| Mac | `PresentInkMac` | **My Mac** |
| iPad | `PresentInkCompanion` | your connected iPad or an iPad simulator |

The iPad needs Developer Mode. The simulator works without a team. Always update both apps together.

**Installing:** Copy the whole signed `PresentInk.app` to the Applications folder. Without its signature, the app cannot reach the keychain and reports error −34018.

**An identifier of your own:** If your team cannot sign `de.presentink`, search the project for it and replace it everywhere, including the keychain groups, the entitlements and `Apps/macOS/ShortcutAutomation.swift`.

| Command | Purpose |
|---|---|
| `Tools/build.sh mac` | builds the Mac app; also `ipad` and `simulator` |
| `swift test --package-path Packages/PresentInkCore` | tests the drawing model and settings |
| `swift test --package-path Packages/PresentInkLink` | tests the connection |
| `python3 Tools/render_help.py` | creates the offline help from `Docs/` |

## Connecting an iPad

1. Bring both devices into the same local network and choose **Connection → Connect iPad** on the Mac.
2. Open the companion app, choose **Connect to Mac** and enter the Mac's 32-character key once.
3. For the live picture, tap **Show Mac Screen** and approve it on the Mac.

## Shortcuts

| Keys | Action |
|---|---|
| Control–Option–A | draw or operate |
| Control–Option–W | show or minimize the drawer |
| Control–Option–Escape | release the mouse and hide the annotations |
| P, H, L, A, R, O, E, T | pen, highlighter, line, arrow, rectangle, ellipse, eraser, text; while drawing |

## Privacy

- No server of its own, no account, no ads, no tracking.
- Mac and iPad talk to each other directly in the local network, encrypted with your pairing key. It is kept in the keychain.
- The Mac's screen is captured only for the preview you approved. The pictures go to your iPad and are not saved.
- macOS asks before PresentInk may record the screen or control Keynote and PowerPoint.

## How it is built

Swift with SwiftUI, AppKit and UIKit, without third-party packages.

| Folder | Content |
|---|---|
| `Apps/` | the Mac app, the iPad app and the Shortcuts extension |
| `Packages/PresentInkCore/` | drawing model, geometry, settings and translations, with tests |
| `Packages/PresentInkLink/` | connection, pairing and preview, with tests |
| `SharedUI/` | what both apps share: drawing the strokes, the About window |
| `Automation/` | AppleScript examples |
| `Docs/` | user guide, [automation reference](Docs/Automation.md) and [architecture](Docs/Architecture.md) (both in German) |

PresentInk was developed with AI assistance.

## Bug reports and ideas

Bug reports and ideas are welcome. I do not accept pull requests at the moment.

## No warranty

PresentInk is provided as is, without warranty: I promise neither freedom from errors nor further development, nor an answer to every report or question. Use it at your own risk.

## License

© 2026 Leif Jensen-Pistorius. All rights reserved.

The source code is published for reading. You may build it and try it out for yourself. Distributing or selling it, changed or unchanged, is not allowed. The full text is in [LICENSE](LICENSE). Only the reusable About window, `SharedUI/AppAboutView.swift`, is under the [MIT License](SharedUI/AppAboutView-LICENSE.txt).

PresentInk is an independent project and is not affiliated with Apple, Microsoft or The Document Foundation.
