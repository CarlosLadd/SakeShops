import Foundation
@testable import SakeNetworking

/// A configurable ``HTTPClient`` test double.
///
/// It either returns a canned payload with a given status code or throws a
/// preset error, letting tests drive every branch of ``APIClient`` without any
/// real networking.
struct MockHTTPClient: HTTPClient {
    enum Behaviour: Sendable {
        case success(data: Data, statusCode: Int)
        case failure(NetworkError)
    }

    let behaviour: Behaviour
    private let url = URL(string: "https://test.example")!

    func data(for request: URLRequest) async throws -> (Data, HTTPURLResponse) {
        switch behaviour {
        case .success(let data, let statusCode):
            let response = HTTPURLResponse(
                url: request.url ?? url,
                statusCode: statusCode,
                httpVersion: nil,
                headerFields: nil
            )!
            return (data, response)
        case .failure(let error):
            throw error
        }
    }
}
