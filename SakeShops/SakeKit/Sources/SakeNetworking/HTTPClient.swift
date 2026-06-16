import Foundation

/// A low-level transport abstraction that performs a `URLRequest` and returns
/// the raw payload alongside the HTTP response.
///
/// Keeping this protocol minimal means it can be backed by `URLSession` in
/// production, by a bundled-file stub for offline data, or by a mock in tests —
/// all without changing the higher-level ``NetworkService``.
public protocol HTTPClient: Sendable {
    func data(for request: URLRequest) async throws -> (Data, HTTPURLResponse)
}
