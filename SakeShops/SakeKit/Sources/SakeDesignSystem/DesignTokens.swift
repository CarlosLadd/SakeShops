import SwiftUI

/// Centralised design constants so spacing, sizing, and corner radii are defined
/// once and reused everywhere — no magic numbers scattered through the views.
public enum DesignTokens {
    public enum Spacing {
        public static let xSmall: CGFloat = 4
        public static let small: CGFloat = 8
        public static let medium: CGFloat = 12
        public static let large: CGFloat = 16
        public static let xLarge: CGFloat = 24
    }

    public enum CornerRadius {
        public static let medium: CGFloat = 12
        public static let large: CGFloat = 16
    }

    public enum ImageSize {
        public static let thumbnail: CGFloat = 64
        public static let heroHeight: CGFloat = 240
    }
}
