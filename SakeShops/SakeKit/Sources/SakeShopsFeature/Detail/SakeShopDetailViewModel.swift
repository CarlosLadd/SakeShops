import Foundation
import Observation
import SakeDesignSystem
import SakeDomain

/// Drives the sake shop detail screen.
///
/// Beyond exposing the shop, it owns the two user actions that have logic worth
/// testing: resolving a maps URL (preferring the supplied link, falling back to
/// the coordinates) and presenting the website in an in-app browser.
@MainActor
@Observable
public final class SakeShopDetailViewModel {
    public let shop: SakeShop

    /// Non-nil while the in-app website browser sheet is presented.
    public var presentedWebsite: IdentifiableURL?

    public init(shop: SakeShop) {
        self.shop = shop
    }

    /// The destination opened when the address is tapped. Prefers the supplied
    /// maps link and otherwise builds an Apple Maps query from the coordinates.
    public var mapsURL: URL? {
        shop.googleMapsURL ?? appleMapsURL
    }

    public var hasWebsite: Bool {
        shop.websiteURL != nil
    }

    /// Presents the shop's website in an in-app Safari sheet, if one exists.
    public func didTapWebsite() {
        guard let websiteURL = shop.websiteURL else { return }
        presentedWebsite = IdentifiableURL(websiteURL)
    }

    private var appleMapsURL: URL? {
        var components = URLComponents()
        components.scheme = "http"
        components.host = "maps.apple.com"
        components.queryItems = [
            URLQueryItem(name: "ll", value: "\(shop.coordinates.latitude),\(shop.coordinates.longitude)"),
            URLQueryItem(name: "q", value: shop.name)
        ]
        return components.url
    }
}
