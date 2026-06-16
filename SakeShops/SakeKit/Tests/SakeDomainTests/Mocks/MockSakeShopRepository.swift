import Foundation
import SakeDomain

/// A ``SakeShopRepository`` test double returning a preset result.
struct MockSakeShopRepository: SakeShopRepository {
    let result: Result<[SakeShop], MockError>

    enum MockError: Error { case failed }

    func fetchShops() async throws -> [SakeShop] {
        try result.get()
    }
}
