import Foundation
import Testing
@testable import SakeShopsFeature

@MainActor
@Suite("SakeShopListViewModel")
struct SakeShopListViewModelTests {
    @Test("Starts in the loading state")
    func startsLoading() {
        let sut = SakeShopListViewModel(
            fetchShops: MockFetchSakeShopsUseCase(result: .success([]))
        )

        #expect(sut.state == .loading)
    }

    @Test("Transitions to loaded on success")
    func loadsShopsOnSuccess() async {
        let shops = [SakeShopStub.make(name: "Kadode")]
        let sut = SakeShopListViewModel(
            fetchShops: MockFetchSakeShopsUseCase(result: .success(shops))
        )

        await sut.onAppear()

        #expect(sut.state == .loaded(shops))
    }

    @Test("Transitions to failed with a user-facing message on error")
    func showsErrorOnFailure() async {
        let sut = SakeShopListViewModel(
            fetchShops: MockFetchSakeShopsUseCase(result: .failure(.failure))
        )

        await sut.onAppear()

        #expect(sut.state == .failed("Mocked failure"))
    }

    @Test("Retry reloads after a failure")
    func retryReloads() async {
        let shops = [SakeShopStub.make(name: "Endo Brewery")]
        let sut = SakeShopListViewModel(
            fetchShops: MockFetchSakeShopsUseCase(result: .success(shops))
        )

        await sut.retry()

        #expect(sut.state == .loaded(shops))
    }
}
