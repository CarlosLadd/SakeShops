import Foundation

/// Provides access to sake shops from an underlying data source.
///
/// The domain layer owns this abstraction; the data layer implements it. This
/// inversion (Dependency Inversion Principle) lets the source of the data —
/// remote API, bundled JSON, cache — change without affecting use cases.
public protocol SakeShopRepository: Sendable {
    func fetchShops() async throws -> [SakeShop]
}
