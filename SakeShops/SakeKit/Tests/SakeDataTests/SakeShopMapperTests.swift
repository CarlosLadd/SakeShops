import Foundation
import Testing
import SakeDomain
@testable import SakeData

@Suite("SakeShopMapper")
struct SakeShopMapperTests {
    @Test("Maps all fields from a complete DTO")
    func mapsCompleteDTO() {
        let dto = SakeShopDTO(
            name: "Endo Brewery",
            description: "Historic brewery.",
            picture: "https://example.com/photo.png",
            rating: 4.5,
            address: "Nagano",
            coordinates: [36.64, 138.18],
            googleMapsLink: "https://maps.example.com/endo",
            website: "https://endo.example.com"
        )

        let shop = SakeShopMapper.map(dto)

        #expect(shop.name == "Endo Brewery")
        #expect(shop.rating == 4.5)
        #expect(shop.pictureURL?.absoluteString == "https://example.com/photo.png")
        #expect(shop.coordinates.latitude == 36.64)
        #expect(shop.coordinates.longitude == 138.18)
        #expect(shop.websiteURL?.absoluteString == "https://endo.example.com")
    }

    @Test("Maps a null picture to a nil URL")
    func mapsNullPicture() {
        let dto = SakeShopDTO(
            name: "Midori Nagano",
            description: "Shopping center.",
            picture: nil,
            rating: 4.0,
            address: "Nagano",
            coordinates: [36.64, 138.18],
            googleMapsLink: nil,
            website: nil
        )

        let shop = SakeShopMapper.map(dto)

        #expect(shop.pictureURL == nil)
        #expect(shop.googleMapsURL == nil)
        #expect(shop.websiteURL == nil)
    }

    @Test("Falls back to zeroed coordinates when the array is malformed")
    func mapsMalformedCoordinates() {
        let dto = SakeShopDTO(
            name: "Broken",
            description: "Missing a coordinate.",
            picture: nil,
            rating: 0,
            address: "Unknown",
            coordinates: [36.64],
            googleMapsLink: nil,
            website: nil
        )

        let shop = SakeShopMapper.map(dto)

        #expect(shop.coordinates == .init(latitude: 0, longitude: 0))
    }
}
