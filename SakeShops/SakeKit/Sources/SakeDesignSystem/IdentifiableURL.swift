import Foundation

/// A lightweight `Identifiable` wrapper around `URL`.
///
/// SwiftUI's `sheet(item:)` requires an `Identifiable` value; a bare `URL` is
/// not, so this wrapper lets any screen drive a sheet from an optional URL.
public struct IdentifiableURL: Identifiable {
    public let id: URL
    public var url: URL { id }

    public init(_ url: URL) {
        self.id = url
    }
}
