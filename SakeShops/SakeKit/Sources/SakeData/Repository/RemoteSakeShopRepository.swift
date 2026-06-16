import Foundation
import SakeDomain
import SakeNetworking

/// A ``SakeShopRepository`` that fetches shops through the networking layer.
///
/// It is deliberately agnostic about *where* the bytes come from: point the
/// injected ``NetworkService`` at a live API or at the bundled-file client and
/// the repository behaves identically. This is the seam that makes the solution
/// re-usable for a different data source.
public struct RemoteSakeShopRepository: SakeShopRepository {
    private let service: NetworkService
    private let endpoint: Endpoint

    public init(service: NetworkService, endpoint: Endpoint) {
        self.service = service
        self.endpoint = endpoint
    }

    public func fetchShops() async throws -> [SakeShop] {
        let dtos = try await service.request(endpoint, as: [SakeShopDTO].self)
        return SakeShopMapper.map(dtos)
    }
}
