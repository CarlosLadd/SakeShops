import Foundation
import Testing
@testable import SakeDomain

@Suite("DefaultFetchSakeShopsUseCase")
struct FetchSakeShopsUseCaseTests {
    @Test("Returns shops sorted by rating, highest first")
    func sortsByRatingDescending() async throws {
        let shops = [
            SakeShopStub.make(name: "Low", rating: 3.0),
            SakeShopStub.make(name: "High", rating: 4.8),
            SakeShopStub.make(name: "Mid", rating: 4.0)
        ]
        let repository = MockSakeShopRepository(result: .success(shops))
        let sut = DefaultFetchSakeShopsUseCase(repository: repository)

        let result = try await sut.execute()

        #expect(result.map(\.name) == ["High", "Mid", "Low"])
    }

    @Test("Propagates repository errors")
    func propagatesRepositoryError() async {
        let repository = MockSakeShopRepository(result: .failure(.failed))
        let sut = DefaultFetchSakeShopsUseCase(repository: repository)

        await #expect(throws: MockSakeShopRepository.MockError.self) {
            _ = try await sut.execute()
        }
    }
}
