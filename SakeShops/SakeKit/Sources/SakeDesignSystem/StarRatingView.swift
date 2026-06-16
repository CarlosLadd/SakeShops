import SwiftUI

/// A reusable star rating indicator.
///
/// Renders full, half, and empty stars for any rating on a configurable scale.
/// It is purely presentational and data-source agnostic, so it can display the
/// rating of a sake shop today or any other rated entity tomorrow.
public struct StarRatingView: View {
    private let rating: Double
    private let maximumRating: Int
    private let showsNumericValue: Bool

    public init(
        rating: Double,
        maximumRating: Int = 5,
        showsNumericValue: Bool = true
    ) {
        self.rating = rating
        self.maximumRating = maximumRating
        self.showsNumericValue = showsNumericValue
    }

    public var body: some View {
        HStack(spacing: DesignTokens.Spacing.xSmall) {
            ForEach(0..<maximumRating, id: \.self) { index in
                Image(systemName: symbolName(for: index))
                    .foregroundStyle(.yellow)
            }

            if showsNumericValue {
                Text(formattedRating)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .padding(.leading, DesignTokens.Spacing.xSmall)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityLabel)
    }

    /// Chooses a full, half, or empty star for the star at `index`.
    private func symbolName(for index: Int) -> String {
        let starValue = Double(index) + 1
        if rating >= starValue {
            return "star.fill"
        } else if rating >= starValue - 0.5 {
            return "star.leadinghalf.filled"
        } else {
            return "star"
        }
    }

    private var formattedRating: String {
        String(format: "%.1f", rating)
    }

    private var accessibilityLabel: String {
        "Rated \(formattedRating) out of \(maximumRating) stars"
    }
}

#Preview {
    VStack(alignment: .leading, spacing: DesignTokens.Spacing.medium) {
        StarRatingView(rating: 4.6)
        StarRatingView(rating: 3.5)
        StarRatingView(rating: 2.0, showsNumericValue: false)
    }
    .padding()
}
