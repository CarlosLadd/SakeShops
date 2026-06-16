import SwiftUI
import SakeDesignSystem
import SakeDomain

/// The detail screen for a single sake shop: hero image, description, rating,
/// a tappable address that opens Maps, and a button to visit the website.
public struct SakeShopDetailView: View {
    @State private var viewModel: SakeShopDetailViewModel
    @Environment(\.openURL) private var openURL

    public init(viewModel: SakeShopDetailViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: DesignTokens.Spacing.large) {
                heroImage
                header
                Text(viewModel.shop.description)
                    .font(.body)
                addressButton
                websiteButton
            }
            .padding(DesignTokens.Spacing.large)
        }
        .navigationTitle(viewModel.shop.name)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(item: $viewModel.presentedWebsite) { website in
            SafariView(url: website.url)
                .ignoresSafeArea()
        }
    }

    private var heroImage: some View {
        RemoteImageView(url: viewModel.shop.pictureURL)
            .frame(height: DesignTokens.ImageSize.heroHeight)
            .frame(maxWidth: .infinity)
            .clipShape(RoundedRectangle(cornerRadius: DesignTokens.CornerRadius.large))
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.small) {
            Text(viewModel.shop.name)
                .font(.title)
                .fontWeight(.bold)
            StarRatingView(rating: viewModel.shop.rating)
        }
    }

    /// The address acts as a button that opens the location in Maps.
    private var addressButton: some View {
        Button {
            if let mapsURL = viewModel.mapsURL {
                openURL(mapsURL)
            }
        } label: {
            Label(viewModel.shop.address, systemImage: "mappin.and.ellipse")
                .multilineTextAlignment(.leading)
        }
        .disabled(viewModel.mapsURL == nil)
    }

    @ViewBuilder
    private var websiteButton: some View {
        if viewModel.hasWebsite {
            Button {
                viewModel.didTapWebsite()
            } label: {
                Label("Visit Website", systemImage: "safari")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .accessibilityIdentifier(AccessibilityIdentifier.visitWebsiteButton)
        }
    }
}
