import Foundation
import Observation
import SakeDomain

/// Drives the sake shop list screen.
///
/// The view model owns a small, explicit state machine (`loading` → `loaded` /
/// `failed`) so the view is a pure function of `state`. It depends only on the
/// ``FetchSakeShopsUseCase`` abstraction, which keeps it fully unit-testable
/// with a mock and free of any networking knowledge.
@MainActor
@Observable
public final class SakeShopListViewModel {
    /// The mutually-exclusive states the list screen can be in.
    public enum State: Equatable {
        case loading
        case loaded([SakeShop])
        case failed(String)
    }

    public private(set) var state: State = .loading

    private let fetchShops: FetchSakeShopsUseCase

    public init(fetchShops: FetchSakeShopsUseCase) {
        self.fetchShops = fetchShops
    }

    /// Loads shops the first time the view appears. Subsequent appearances are
    /// ignored so navigating back doesn't trigger a redundant reload.
    public func onAppear() async {
        guard case .loading = state else { return }
        await load()
    }

    /// Re-runs the load, used by the error state's retry button.
    public func retry() async {
        await load()
    }

    private func load() async {
        state = .loading
        do {
            let shops = try await fetchShops.execute()
            state = .loaded(shops)
        } catch {
            state = .failed(userFacingMessage(for: error))
        }
    }

    /// Prefers a localized, user-facing description when the error provides one.
    private func userFacingMessage(for error: Error) -> String {
        (error as? LocalizedError)?.errorDescription
            ?? "Something went wrong. Please try again."
    }
}
