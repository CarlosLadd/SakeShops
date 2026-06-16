import Foundation
import SakeNetworking

/// A ``NetworkService`` test double that returns canned JSON (which it decodes
/// into the requested type) or throws a preset error.
struct MockNetworkService: NetworkService {
    let result: Result<Data, NetworkError>

    func request<Response: Decodable>(
        _ endpoint: Endpoint,
        as type: Response.Type
    ) async throws -> Response {
        let data = try result.get()
        do {
            return try JSONDecoder().decode(Response.self, from: data)
        } catch {
            throw NetworkError.decoding(message: error.localizedDescription)
        }
    }
}
