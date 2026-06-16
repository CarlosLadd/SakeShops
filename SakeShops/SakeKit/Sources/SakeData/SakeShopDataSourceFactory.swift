import Foundation
import SakeDomain
import SakeNetworking

/// Builds fully-wired ``SakeShopRepository`` instances.
///
/// The factory localises all data-source details — the resource file name, the
/// stand-in base URL, the choice of transport — so the composition root only
/// has to ask for "the local repository" without knowing how it is assembled.
public enum SakeShopDataSourceFactory {
    /// Identifiers for the bundled data and its stand-in endpoint, kept here so
    /// they are defined exactly once.
    private enum Constants {
        static let resourceName = "sake_shops"
        static let baseURL = URL(string: "https://local.bundle")!
        static let path = "sake_shops"
    }

    /// A repository backed by the JSON file bundled in the `SakeData` module.
    public static func makeLocalRepository() -> SakeShopRepository {
        let client = BundleHTTPClient(bundle: .module, resourceName: Constants.resourceName)
        let service = APIClient(client: client)
        let endpoint = Endpoint(baseURL: Constants.baseURL, path: Constants.path)
        return RemoteSakeShopRepository(service: service, endpoint: endpoint)
    }
}
