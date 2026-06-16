import Foundation
import SakeDomain

/// Translates ``SakeShopDTO`` wire models into domain ``SakeShop`` entities.
///
/// Lenient by design: a malformed URL becomes `nil` rather than failing the
/// whole list, and coordinates default to `(0, 0)` only when absent so a single
/// bad record never blocks the user from seeing the rest of the shops.
enum SakeShopMapper {
    static func map(_ dto: SakeShopDTO) -> SakeShop {
        SakeShop(
            name: dto.name,
            description: dto.description,
            pictureURL: dto.picture.flatMap(URL.init(string:)),
            rating: dto.rating,
            address: dto.address,
            coordinates: makeCoordinates(from: dto.coordinates),
            googleMapsURL: dto.googleMapsLink.flatMap(URL.init(string:)),
            websiteURL: dto.website.flatMap(URL.init(string:))
        )
    }

    static func map(_ dtos: [SakeShopDTO]) -> [SakeShop] {
        dtos.map(map)
    }

    private static func makeCoordinates(from values: [Double]) -> Coordinates {
        guard values.count == 2 else {
            return Coordinates(latitude: 0, longitude: 0)
        }
        return Coordinates(latitude: values[0], longitude: values[1])
    }
}
