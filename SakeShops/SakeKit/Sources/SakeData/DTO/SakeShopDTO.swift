import Foundation

/// The wire format of a sake shop, matching the supplied JSON exactly.
///
/// Keeping the DTO separate from the domain ``SakeShop`` means the API contract
/// can change (new fields, renamed keys) without rippling into the rest of the
/// app — only the mapper has to adapt.
struct SakeShopDTO: Decodable, Equatable {
    let name: String
    let description: String
    let picture: String?
    let rating: Double
    let address: String
    /// `[latitude, longitude]` as provided by the source.
    let coordinates: [Double]
    let googleMapsLink: String?
    let website: String?

    enum CodingKeys: String, CodingKey {
        case name
        case description
        case picture
        case rating
        case address
        case coordinates
        case googleMapsLink = "google_maps_link"
        case website
    }
}
