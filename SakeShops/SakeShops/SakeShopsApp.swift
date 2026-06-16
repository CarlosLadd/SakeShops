import SwiftUI
import SakeShopsFeature

/// The application entry point.
///
/// It stays intentionally thin: it asks the composition root for a fully-wired
/// view model and hands it to the feature's list screen. No business logic,
/// networking, or data access lives here.
@main
struct SakeShopsApp: App {
    var body: some Scene {
        WindowGroup {
            SakeShopListView(viewModel: AppComposition.makeShopListViewModel())
        }
    }
}
