import SwiftUI
import SakeDomain
import SakeDesignSystem

/// A single row in the sake shop list: thumbnail, name, address, and rating.
///
/// Composed entirely from reusable design-system components so its look stays
/// consistent with the rest of the app.
struct SakeShopRowView: View {
    let shop: SakeShop

    var body: some View {
        HStack(spacing: DesignTokens.Spacing.medium) {
            RemoteImageView(url: shop.pictureURL)
                .frame(
                    width: DesignTokens.ImageSize.thumbnail,
                    height: DesignTokens.ImageSize.thumbnail
                )
                .clipShape(RoundedRectangle(cornerRadius: DesignTokens.CornerRadius.medium))

            VStack(alignment: .leading, spacing: DesignTokens.Spacing.xSmall) {
                Text(shop.name)
                    .font(.headline)
                    .lineLimit(2)

                Text(shop.address)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)

                StarRatingView(rating: shop.rating)
            }
        }
        .padding(.vertical, DesignTokens.Spacing.xSmall)
    }
}
