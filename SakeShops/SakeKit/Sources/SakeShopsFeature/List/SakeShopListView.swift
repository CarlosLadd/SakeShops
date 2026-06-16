import SwiftUI
import SakeDomain
import SakeDesignSystem

/// The list screen: shows all sake shops and navigates to a shop's details.
///
/// The view renders purely from ``SakeShopListViewModel/state`` and owns the
/// `NavigationStack`, using value-based navigation so a tapped ``SakeShop``
/// drives the destination.
public struct SakeShopListView: View {
    @State private var viewModel: SakeShopListViewModel

    public init(viewModel: SakeShopListViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    public var body: some View {
        NavigationStack {
            content
                .navigationTitle("Sake Shops")
                .navigationDestination(for: SakeShop.self) { shop in
                    SakeShopDetailView(viewModel: SakeShopDetailViewModel(shop: shop))
                }
        }
        .task {
            await viewModel.onAppear()
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ProgressView("Loading shops…")
                .frame(maxWidth: .infinity, maxHeight: .infinity)

        case .loaded(let shops):
            List(shops) { shop in
                NavigationLink(value: shop) {
                    SakeShopRowView(shop: shop)
                }
                .accessibilityIdentifier(AccessibilityIdentifier.shopRow)
            }
            .listStyle(.plain)
            .accessibilityIdentifier(AccessibilityIdentifier.shopList)

        case .failed(let message):
            ErrorStateView(message: message) {
                Task { await viewModel.retry() }
            }
        }
    }
}
