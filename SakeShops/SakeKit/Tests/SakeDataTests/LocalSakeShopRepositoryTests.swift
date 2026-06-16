import Foundation
import Testing
@testable import SakeData

/// An integration test that exercises the real wiring produced by the factory:
/// ``BundleHTTPClient`` → ``APIClient`` → ``RemoteSakeShopRepository`` against
/// the actual bundled JSON. This guards the data file and the decoding pipeline
/// together.
@Suite("Local sake shop repository (bundled JSON)")
struct LocalSakeShopRepositoryTests {
    @Test("Loads every shop from the bundled data file")
    func loadsAllBundledShops() async throws {
        let repository = SakeShopDataSourceFactory.makeLocalRepository()

        let shops = try await repository.fetchShops()

        #expect(shops.count == 10)
        #expect(shops.contains { $0.name == "Endo Brewery" })
    }
}
