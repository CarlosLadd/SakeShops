import Foundation

/// A declarative description of a single network request.
///
/// An `Endpoint` is intentionally transport-agnostic: it carries everything
/// needed to *build* a request but performs no I/O itself. This keeps request
/// definitions easy to read, test, and reuse across different APIs.
public struct Endpoint: Equatable, Sendable {
    /// The base URL the `path` is resolved against (for example `https://api.example.com`).
    public let baseURL: URL
    /// The path appended to the `baseURL` (for example `/shops`).
    public let path: String
    /// The HTTP verb used for the request.
    public let method: HTTPMethod
    /// Query items appended to the resolved URL, if any.
    public let queryItems: [URLQueryItem]
    /// Additional header fields merged into the request.
    public let headers: [String: String]
    /// The raw HTTP body, if any.
    public let body: Data?

    public init(
        baseURL: URL,
        path: String,
        method: HTTPMethod = .get,
        queryItems: [URLQueryItem] = [],
        headers: [String: String] = [:],
        body: Data? = nil
    ) {
        self.baseURL = baseURL
        self.path = path
        self.method = method
        self.queryItems = queryItems
        self.headers = headers
        self.body = body
    }

    /// Builds a `URLRequest` from the endpoint description.
    /// - Throws: ``NetworkError/invalidURL`` when the components cannot form a valid URL.
    public func makeURLRequest() throws -> URLRequest {
        let url = path.isEmpty ? baseURL : baseURL.appendingPathComponent(path)

        guard var components = URLComponents(url: url, resolvingAgainstBaseURL: false) else {
            throw NetworkError.invalidURL
        }

        if !queryItems.isEmpty {
            components.queryItems = queryItems
        }

        guard let finalURL = components.url else {
            throw NetworkError.invalidURL
        }

        var request = URLRequest(url: finalURL)
        request.httpMethod = method.rawValue
        request.httpBody = body
        headers.forEach { request.setValue($0.value, forHTTPHeaderField: $0.key) }
        return request
    }
}
