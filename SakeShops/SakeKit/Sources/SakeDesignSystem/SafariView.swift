import SwiftUI
import SafariServices

/// Presents a URL inside an in-app Safari "custom tab" (`SFSafariViewController`).
///
/// This is the only place UIKit is bridged, via `UIViewControllerRepresentable`,
/// because SwiftUI has no native in-app browser. Presenting it as a sheet keeps
/// the user inside the app while viewing a shop's website.
public struct SafariView: UIViewControllerRepresentable {
    private let url: URL

    public init(url: URL) {
        self.url = url
    }

    public func makeUIViewController(context: Context) -> SFSafariViewController {
        SFSafariViewController(url: url)
    }

    public func updateUIViewController(_ controller: SFSafariViewController, context: Context) {}
}
