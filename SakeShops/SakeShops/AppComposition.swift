import SakeData
import SakeDomain
import SakeShopsFeature

/// The app's composition root.
///
/// This is the single place that knows about concrete implementations and wires
/// them together: bundled data source → repository → use case → view model.
/// Keeping the graph here means every module below depends only on abstractions,
/// and re-pointing the app at a live API is a one-line change inside the factory.
enum AppComposition {
    @MainActor
    static func makeShopListViewModel() -> SakeShopListViewModel {
        let repository = SakeShopDataSourceFactory.makeLocalRepository()
        let fetchShops = DefaultFetchSakeShopsUseCase(repository: repository)
        return SakeShopListViewModel(fetchShops: fetchShops)
    }
}
