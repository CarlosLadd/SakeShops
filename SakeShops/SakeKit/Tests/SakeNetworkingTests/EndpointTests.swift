import Foundation
import Testing
@testable import SakeNetworking

@Suite("Endpoint")
struct EndpointTests {
    @Test("Builds a URL request with path, query, method, and headers")
    func buildsURLRequest() throws {
        let endpoint = Endpoint(
            baseURL: URL(string: "https://api.example.com")!,
            path: "shops",
            method: .get,
            queryItems: [URLQueryItem(name: "page", value: "1")],
            headers: ["Accept": "application/json"]
        )

        let request = try endpoint.makeURLRequest()

        #expect(request.url?.absoluteString == "https://api.example.com/shops?page=1")
        #expect(request.httpMethod == "GET")
        #expect(request.value(forHTTPHeaderField: "Accept") == "application/json")
    }
}
