import Foundation
import SakeDomain

/// Convenience factory for building ``SakeShop`` values in tests so individual
/// tests only specify the fields they care about.
enum SakeShopStub {
    static func make(name: String = "Test Shop", rating: Double = 4.0) -> SakeShop {
        SakeShop(
            name: name,
            description: "A test sake shop.",
            pictureURL: nil,
            rating: rating,
            address: "Nagano",
            coordinates: Coordinates(latitude: 36.64, longitude: 138.18),
            googleMapsURL: nil,
            websiteURL: nil
        )
    }
}
