import SwiftUI

/// Loads and displays a remote image with graceful loading, failure, and
/// missing-URL states.
///
/// Wrapping `AsyncImage` in one place means every screen handles a `nil` or
/// broken image URL identically — a requirement here because some shops ship no
/// picture at all.
public struct RemoteImageView: View {
    private let url: URL?
    private let contentMode: ContentMode

    public init(url: URL?, contentMode: ContentMode = .fill) {
        self.url = url
        self.contentMode = contentMode
    }

    public var body: some View {
        // A flexible, zero-intrinsic-size container that adopts exactly the
        // frame the caller proposes. The image is drawn as a clipped overlay so
        // an `.fill` image can never report an oversized intrinsic width and
        // push the surrounding layout beyond the screen bounds.
        Color.clear
            .overlay {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: contentMode)
                    case .failure:
                        placeholder(systemImage: "photo.badge.exclamationmark")
                    case .empty:
                        if url == nil {
                            placeholder(systemImage: "photo")
                        } else {
                            ProgressView()
                        }
                    @unknown default:
                        placeholder(systemImage: "photo")
                    }
                }
            }
            .clipped()
    }

    /// A neutral fallback shown while loading fails or no image exists.
    private func placeholder(systemImage: String) -> some View {
        ZStack {
            Rectangle()
                .fill(.quaternary)
            Image(systemName: systemImage)
                .font(.title)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    RemoteImageView(url: nil)
        .frame(width: 120, height: 120)
        .clipShape(RoundedRectangle(cornerRadius: DesignTokens.CornerRadius.medium))
}
