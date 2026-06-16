import Foundation

/// The production ``HTTPClient`` backed by `URLSession`.
///
/// Transport-level failures are normalised into ``NetworkError/transport(message:)``
/// and a non-HTTP response into ``NetworkError/invalidResponse`` so callers only
/// ever deal with the layer's own error type.
public struct URLSessionHTTPClient: HTTPClient {
    private let session: URLSession

    public init(session: URLSession = .shared) {
        self.session = session
    }

    public func data(for request: URLRequest) async throws -> (Data, HTTPURLResponse) {
        do {
            let (data, response) = try await session.data(for: request)
            guard let httpResponse = response as? HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }
            return (data, httpResponse)
        } catch let error as NetworkError {
            throw error
        } catch {
            throw NetworkError.transport(message: error.localizedDescription)
        }
    }
}
