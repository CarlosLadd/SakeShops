import Foundation
import Testing
@testable import SakeNetworking

private struct SamplePayload: Decodable, Equatable {
    let message: String
}

@Suite("APIClient")
struct APIClientTests {
    private let endpoint = Endpoint(baseURL: URL(string: "https://test.example")!, path: "payload")

    @Test("Decodes a successful response")
    func decodesSuccessfulResponse() async throws {
        let data = #"{"message":"hello"}"#.data(using: .utf8)!
        let client = MockHTTPClient(behaviour: .success(data: data, statusCode: 200))
        let sut = APIClient(client: client)

        let result = try await sut.request(endpoint, as: SamplePayload.self)

        #expect(result == SamplePayload(message: "hello"))
    }

    @Test("Maps a non-2xx status code to .unacceptableStatusCode")
    func mapsUnacceptableStatusCode() async {
        let client = MockHTTPClient(behaviour: .success(data: Data(), statusCode: 500))
        let sut = APIClient(client: client)

        await #expect(throws: NetworkError.unacceptableStatusCode(500)) {
            _ = try await sut.request(endpoint, as: SamplePayload.self)
        }
    }

    @Test("Maps invalid JSON to a decoding error")
    func mapsDecodingError() async {
        let client = MockHTTPClient(behaviour: .success(data: Data("not json".utf8), statusCode: 200))
        let sut = APIClient(client: client)

        await #expect(throws: NetworkError.self) {
            _ = try await sut.request(endpoint, as: SamplePayload.self)
        }
    }

    @Test("Propagates a transport failure from the client")
    func propagatesTransportFailure() async {
        let client = MockHTTPClient(behaviour: .failure(.transport(message: "offline")))
        let sut = APIClient(client: client)

        await #expect(throws: NetworkError.transport(message: "offline")) {
            _ = try await sut.request(endpoint, as: SamplePayload.self)
        }
    }
}
