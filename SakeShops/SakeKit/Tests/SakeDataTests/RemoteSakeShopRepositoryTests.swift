import Foundation
import Testing
import SakeNetworking
@testable import SakeData

@Suite("RemoteSakeShopRepository")
struct RemoteSakeShopRepositoryTests {
    private let endpoint = Endpoint(baseURL: URL(string: "https://test.example")!, path: "shops")

    @Test("Decodes and maps shops returned by the service")
    func decodesAndMapsShops() async throws {
        let json = #"""
        [
          {
            "name": "Kadode",
            "description": "Japanese restaurant.",
            "picture": null,
            "rating": 4.4,
            "address": "Nagano",
            "coordinates": [36.64, 138.18],
            "google_maps_link": null,
            "website": "https://kadode.example.com"
          }
        ]
        """#
        let service = MockNetworkService(result: .success(Data(json.utf8)))
        let sut = RemoteSakeShopRepository(service: service, endpoint: endpoint)

        let shops = try await sut.fetchShops()

        #expect(shops.count == 1)
        #expect(shops.first?.name == "Kadode")
        #expect(shops.first?.pictureURL == nil)
    }

    @Test("Propagates errors from the service")
    func propagatesServiceError() async {
        let service = MockNetworkService(result: .failure(.transport(message: "offline")))
        let sut = RemoteSakeShopRepository(service: service, endpoint: endpoint)

        await #expect(throws: NetworkError.transport(message: "offline")) {
            _ = try await sut.fetchShops()
        }
    }
}
