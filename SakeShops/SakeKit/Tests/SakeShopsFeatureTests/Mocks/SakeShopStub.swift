import Foundation
import SakeDomain

/// Convenience factory for building ``SakeShop`` values in feature tests.
enum SakeShopStub {
    static func make(
        name: String = "Test Shop",
        rating: Double = 4.0,
        googleMapsURL: URL? = nil,
        websiteURL: URL? = nil,
        latitude: Double = 36.64,
        longitude: Double = 138.18
    ) -> SakeShop {
        SakeShop(
            name: name,
            description: "A test sake shop.",
            pictureURL: nil,
            rating: rating,
            address: "Nagano",
            coordinates: Coordinates(latitude: latitude, longitude: longitude),
            googleMapsURL: googleMapsURL,
            websiteURL: websiteURL
        )
    }
}
