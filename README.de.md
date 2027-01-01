<p align="center">
  <img src="Docs/images/icon.png" width="128" alt="Icon von PresentInk">
</p>

<h1 align="center">PresentInk</h1>

<p align="center">
  Zeig, was du meinst: Zeichne am Mac über alles, mit Tastatur und Trackpad oder mit dem Apple Pencil auf dem iPad.<br>
  <a href="README.md">English</a>
</p>

---

<p align="center">
  <img src="Docs/images/de/mac.png" width="820" alt="Eine Folie mit markiertem Titel, Pfeil, Kreis und Beschriftung aus PresentInk, unten der Werkzeug-Drawer">
</p>

PresentInk legt eine durchsichtige Ebene über eine Präsentation, eine Website oder eine Software-Vorführung. Darauf zeichnest du, der Inhalt darunter bleibt unverändert. Mit der Begleit-App zeichnest du auf dem iPad und siehst dort den Bildschirm des Mac.

Die App ist in Entwicklung (Version 0.9.2). Eine fertige Fassung zum Laden gibt es nicht, du kannst sie aber selbst bauen. Mehr auf [presentink.ileif.de](https://presentink.ileif.de/).

## Funktionen

- **Werkzeuge.** Stift, Textmarker, Linie, Pfeil, Rechteck, Ellipse, Text und ein Radierer für ganze Striche. Mit gedrückter Umschalttaste bleiben Proportionen und Winkel fest.
- **Direkt bearbeiten.** Zieh eine Zeichnung, um sie zu verschieben, ihre Enden oder Kanten, um sie zu ändern, und ihre Ecken, um sie zu drehen. Einen Auswahlmodus gibt es nicht, und jeder Schritt lässt sich zurücknehmen.
- **Zeichnen oder bedienen.** Control–Option–A wechselt zwischen dem Zeichnen und der App darunter. Die Anmerkungen bleiben sichtbar.
- **Ein kleiner Drawer.** Werkzeuge, Farben und Strichstärken sind griffbereit. Er lässt sich verkleinern oder ganz ausblenden.
- **Begleit-App fürs iPad.** Zeichne mit Apple Pencil oder Finger über eine verschlüsselte Verbindung im lokalen Netz, auf Wunsch mit Live-Bild vom Mac.
- **Folien wechseln.** Pfeile auf Mac und iPad blättern in Keynote und PowerPoint und löschen dabei die Anmerkungen.
- **Einstellungen und Profile.** Farben, Strichstärken, Deckkraft und Druck des Pencil, zum Beispiel für helle und dunkle Folien.
- **Automatisieren.** Aktionen für Apples App „Kurzbefehle“ und ein AppleScript-Verzeichnis.
- **Zwei Sprachen.** Oberfläche und Offline-Hilfe gibt es auf Deutsch und Englisch.

<p align="center">
  <img src="Docs/images/de/ipad.png" width="720" alt="Die Begleit-App auf dem iPad mit dem Bild des Mac-Bildschirms, den Anmerkungen und dem Werkzeug-Drawer">
</p>

Die Folie und alle Zahlen auf den Bildern sind erfunden.

Die **[Anleitung](Docs/Anleitung.md)** erklärt, wie alles funktioniert.

## Bekannte Grenzen

- **Das Vollbild von LibreOffice Impress funktioniert nicht.** Drawer und Anmerkungen können über der Bildschirmpräsentation unsichtbar bleiben.
- Keynote ist im Vollbild ausprobiert. Teste andere Programme und Bildschirme vor einem Vortrag.
- Anmerkungen werden nicht gespeichert. Beim Beenden der App sind sie weg.
- Ein Bildschirm und ein iPad gleichzeitig. Folienwechsel außerhalb von PresentInk bemerkt die App nicht.

## Voraussetzungen

- macOS 27 oder neuer; für die Begleit-App ein iPad mit iPadOS 27 oder neuer, am besten mit Apple Pencil
- Zum Bauen: Xcode 27.2 und eine Apple ID zum Signieren. Mit einer kostenlosen Apple ID starten die Apps nach 7 Tagen nicht mehr und müssen aus Xcode neu installiert werden.

## Bauen

Lade den Quellcode und lege `Config/Signing.local.xcconfig` an (wird von Git ignoriert), mit deiner Team-ID:

```
DEVELOPMENT_TEAM = DEINETEAMID
```

Öffne dann `PresentInk.xcodeproj`, wähle ein Schema und **Product ▸ Run** (⌘R):

| App | Schema | Ziel |
|---|---|---|
| Mac | `PresentInkMac` | **My Mac** |
| iPad | `PresentInkCompanion` | dein angeschlossenes iPad oder ein iPad-Simulator |

Das iPad braucht den Entwicklermodus. Der Simulator geht ohne Team. Aktualisiere immer beide Apps zusammen.

**Installieren:** Kopiere das ganze signierte `PresentInk.app` in den Programme-Ordner. Ohne Signatur kommt die App nicht an den Schlüsselbund und meldet den Fehler −34018.

**Eigene Kennung:** Kann dein Team `de.presentink` nicht signieren, suche im Projekt danach und ersetze es überall, auch in den Schlüsselbund-Gruppen, den Entitlements und in `Apps/macOS/ShortcutAutomation.swift`.

| Befehl | Zweck |
|---|---|
| `Tools/build.sh mac` | baut die Mac-App; auch `ipad` und `simulator` |
| `swift test --package-path Packages/PresentInkCore` | testet Zeichenmodell und Einstellungen |
| `swift test --package-path Packages/PresentInkLink` | testet die Verbindung |
| `python3 Tools/render_help.py` | erzeugt die Offline-Hilfe aus `Docs/` |

## Ein iPad verbinden

1. Bring beide Geräte ins selbe lokale Netz und wähle am Mac **Verbindung → iPad verbinden**.
2. Öffne die Begleit-App, wähle **Mac verbinden** und gib einmal den 32-stelligen Schlüssel des Mac ein.
3. Für das Live-Bild tippe auf **Mac-Bildschirm anzeigen** und gib es am Mac frei.

## Tastenkürzel

| Tasten | Wirkung |
|---|---|
| Control–Option–A | zeichnen oder bedienen |
| Control–Option–W | Drawer zeigen oder verkleinern |
| Control–Option–Escape | Maus freigeben und Anmerkungen ausblenden |
| P, H, L, A, R, O, E, T | Stift, Textmarker, Linie, Pfeil, Rechteck, Ellipse, Radierer, Text; beim Zeichnen |

## Datenschutz

- Kein eigener Server, kein Konto, keine Werbung, kein Tracking.
- Mac und iPad sprechen im lokalen Netz direkt miteinander, verschlüsselt mit deinem Kopplungsschlüssel. Er liegt im Schlüsselbund.
- Der Bildschirm des Mac wird nur für die Vorschau aufgenommen, die du freigibst. Die Bilder gehen an dein iPad und werden nicht gespeichert.
- macOS fragt, bevor PresentInk den Bildschirm aufnehmen oder Keynote und PowerPoint steuern darf.

## Aufbau

Swift mit SwiftUI, AppKit und UIKit, ohne Fremdpakete.

| Ordner | Inhalt |
|---|---|
| `Apps/` | die Mac-App, die iPad-App und die Kurzbefehle-Erweiterung |
| `Packages/PresentInkCore/` | Zeichenmodell, Geometrie, Einstellungen und Übersetzungen, mit Tests |
| `Packages/PresentInkLink/` | Verbindung, Kopplung und Vorschau, mit Tests |
| `SharedUI/` | was beide Apps teilen: Darstellung der Striche, Infofenster |
| `Automation/` | Beispiele für AppleScript |
| `Docs/` | Anleitung, [Nachschlagewerk zur Automatisierung](Docs/Automation.md) und [Architektur](Docs/Architecture.md) |

PresentInk wurde mit KI-Unterstützung entwickelt.

## Fehlermeldungen und Ideen

Fehlermeldungen und Ideen sind willkommen. Pull Requests nehme ich derzeit nicht an.

## Ohne Gewähr

PresentInk wird so bereitgestellt, wie es ist, ohne Gewähr: Ich sage weder Fehlerfreiheit noch Weiterentwicklung zu, und auch nicht auf jede Meldung oder Frage eine Antwort. Die Nutzung erfolgt auf eigene Gefahr.

## Lizenz

© 2026 Leif Jensen-Pistorius. Alle Rechte vorbehalten.

Der Quellcode ist zum Lesen veröffentlicht. Du darfst ihn für dich selbst bauen und ausprobieren. Weitergeben oder verkaufen darfst du ihn nicht, weder verändert noch unverändert. Der vollständige Text steht auf Englisch in [LICENSE](LICENSE). Nur das wiederverwendbare Infofenster, `SharedUI/AppAboutView.swift`, steht unter der [MIT-Lizenz](SharedUI/AppAboutView-LICENSE.txt).

PresentInk ist ein unabhängiges Projekt und steht in keiner Verbindung zu Apple, Microsoft oder der Document Foundation.
