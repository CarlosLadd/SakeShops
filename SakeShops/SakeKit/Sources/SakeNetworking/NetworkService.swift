import Foundation

/// A high-level networking abstraction that fetches and decodes a `Decodable`
/// value for a given ``Endpoint``.
///
/// Repositories depend on this protocol rather than a concrete client, which
/// keeps them testable (inject a mock) and decoupled from the transport.
public protocol NetworkService: Sendable {
    func request<Response: Decodable>(
        _ endpoint: Endpoint,
        as type: Response.Type
    ) async throws -> Response
}

public extension NetworkService {
    /// Convenience overload that infers the response type from context.
    func request<Response: Decodable>(_ endpoint: Endpoint) async throws -> Response {
        try await request(endpoint, as: Response.self)
    }
}
