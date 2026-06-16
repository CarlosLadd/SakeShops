import Foundation

/// Errors produced by the networking layer.
///
/// Each case maps to a distinct, recoverable failure mode so that higher layers
/// can translate it into user-facing feedback. ``errorDescription`` provides a
/// sensible default message via `LocalizedError`.
public enum NetworkError: Error, Equatable, LocalizedError, Sendable {
    /// The endpoint could not be turned into a valid URL.
    case invalidURL
    /// The response was not an `HTTPURLResponse`.
    case invalidResponse
    /// The server returned a status code outside the accepted range.
    case unacceptableStatusCode(Int)
    /// The transport (URLSession) failed, e.g. no connectivity.
    case transport(message: String)
    /// The payload could not be decoded into the expected type.
    case decoding(message: String)

    public var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "The request address was invalid."
        case .invalidResponse:
            return "The server returned an unexpected response."
        case .unacceptableStatusCode(let code):
            return "The server responded with an error (status \(code))."
        case .transport:
            return "We couldn't reach the server. Please check your connection and try again."
        case .decoding:
            return "We received data we couldn't read. Please try again later."
        }
    }
}
