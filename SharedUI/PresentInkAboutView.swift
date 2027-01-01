import SwiftUI
import PresentInkCore

/// Only this small adapter knows PresentInk names, localization and links.
struct PresentInkAboutView: View {
    static var configuration: AppAboutConfiguration {
        var about = AppAboutConfiguration(
            appName:"PresentInk",
            tagline:inkLocalized("Zeig, was du meinst."),
            author:"Leif Jensen-Pistorius",
            copyright:"© 2026 Leif Jensen-Pistorius"
        )
        about.role = inkLocalized("Design & Entwicklung")
        about.platforms = "MAC + IPAD"
        about.description = inkLocalized("Von der Idee zur sichtbaren Geste. Mit KI-Unterstützung gestaltet und entwickelt.")
        about.footer = inkLocalized("Mit Neugier gemacht.")
        about.websiteURL = URL(string: "https://presentink.ileif.de/")
        about.websiteLabel = inkLocalized("App-Webseite")
        about.repositoryURL = URL(string: "https://github.com/iLeif-de/PresentInk")
        about.repositoryLabel = inkLocalized("Quellcode auf GitHub")
        about.licenseTitle = inkLocalized("Lizenz")
        about.licenseSummary = inkLocalized("PresentInk ist urheberrechtlich geschützt. Alle Rechte vorbehalten. Die App wird ohne Gewähr bereitgestellt.")
        about.licenseDisclosureTitle = inkLocalized("Lizenztext anzeigen")
        about.licenseUnavailableText = inkLocalized("Der Lizenztext konnte nicht geladen werden.")
        about.fallbackIcon = "pencil.and.outline"
        return about
    }
    var body: some View { AppAboutView(configuration:Self.configuration) }
}
