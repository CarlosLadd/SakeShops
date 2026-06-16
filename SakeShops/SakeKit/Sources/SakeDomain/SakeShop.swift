import Foundation

/// A sake shop as understood by the rest of the app.
///
/// This is a pure domain model: it has no knowledge of JSON, networking, or
/// SwiftUI. The data layer is responsible for mapping its DTOs into this type,
/// and the presentation layer consumes it directly.
public struct SakeShop: Identifiable, Equatable, Hashable, Sendable {
    /// A stable identifier assigned during mapping (the source data has no id).
    public let id: UUID
    public let name: String
    public let description: String
    /// The shop's photo. `nil` when the source provides no image.
    public let pictureURL: URL?
    /// The average star rating, expressed on a 0...5 scale.
    public let rating: Double
    public let address: String
    public let coordinates: Coordinates
    /// A direct maps link supplied by the source, when available.
    public let googleMapsURL: URL?
    /// The shop's website, when available.
    public let websiteURL: URL?

    public init(
        id: UUID = UUID(),
        name: String,
        description: String,
        pictureURL: URL?,
        rating: Double,
        address: String,
        coordinates: Coordinates,
        googleMapsURL: URL?,
        websiteURL: URL?
    ) {
        self.id = id
        self.name = name
        self.description = description
        self.pictureURL = pictureURL
        self.rating = rating
        self.address = address
        self.coordinates = coordinates
        self.googleMapsURL = googleMapsURL
        self.websiteURL = websiteURL
    }
}
