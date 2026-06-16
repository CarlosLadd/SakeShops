import Foundation
import SakeDomain

/// A ``FetchSakeShopsUseCase`` test double returning a preset result.
struct MockFetchSakeShopsUseCase: FetchSakeShopsUseCase {
    let result: Result<[SakeShop], MockError>

    /// A error that carries a user-facing message, so view-model error mapping
    /// can be asserted against a known string.
    enum MockError: Error, LocalizedError {
        case failure
        var errorDescription: String? { "Mocked failure" }
    }

    func execute() async throws -> [SakeShop] {
        try result.get()
    }
}
