import Foundation

/// Retrieves the list of sake shops to display.
///
/// The use case is the single entry point the presentation layer talks to. It
/// keeps view models free of repository wiring and gives us a natural seam for
/// business rules (sorting, filtering, deduplication) as the app grows.
public protocol FetchSakeShopsUseCase: Sendable {
    func execute() async throws -> [SakeShop]
}

/// Default implementation that returns the repository's shops sorted by rating,
/// highest first, so the most-loved shops surface at the top of the list.
public struct DefaultFetchSakeShopsUseCase: FetchSakeShopsUseCase {
    private let repository: SakeShopRepository

    public init(repository: SakeShopRepository) {
        self.repository = repository
    }

    public func execute() async throws -> [SakeShop] {
        let shops = try await repository.fetchShops()
        return shops.sorted { $0.rating > $1.rating }
    }
}
