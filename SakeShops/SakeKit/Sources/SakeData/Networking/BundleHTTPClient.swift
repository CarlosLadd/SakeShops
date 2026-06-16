import Foundation
import SakeNetworking

/// An ``HTTPClient`` that serves a JSON file bundled with the app instead of
/// hitting the network.
///
/// The challenge ships its data as a local JSON payload rather than a live
/// endpoint, so this client stands in for the server: it returns the file's
/// bytes with a synthetic `200` response. Because it conforms to the same
/// ``HTTPClient`` protocol as ``URLSessionHTTPClient``, swapping to a real API
/// later is a one-line change in the composition root.
public struct BundleHTTPClient: HTTPClient {
    private let bundle: Bundle
    private let resourceName: String
    private let resourceExtension: String

    public init(
        bundle: Bundle,
        resourceName: String,
        resourceExtension: String = "json"
    ) {
        self.bundle = bundle
        self.resourceName = resourceName
        self.resourceExtension = resourceExtension
    }

    public func data(for request: URLRequest) async throws -> (Data, HTTPURLResponse) {
        guard let url = bundle.url(forResource: resourceName, withExtension: resourceExtension) else {
            throw NetworkError.unacceptableStatusCode(404)
        }

        do {
            let data = try Data(contentsOf: url)
            let response = HTTPURLResponse(
                url: request.url ?? url,
                statusCode: 200,
                httpVersion: nil,
                headerFields: nil
            )!
            return (data, response)
        } catch {
            throw NetworkError.transport(message: error.localizedDescription)
        }
    }
}
