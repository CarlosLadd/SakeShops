import SwiftUI

/// A full-screen error state with a message and a retry action.
///
/// Centralising this gives every screen consistent, user-facing error feedback
/// (a requirement of the challenge) instead of ad-hoc alerts.
public struct ErrorStateView: View {
    private let message: String
    private let retryTitle: String
    private let onRetry: () -> Void

    public init(
        message: String,
        retryTitle: String = "Try Again",
        onRetry: @escaping () -> Void
    ) {
        self.message = message
        self.retryTitle = retryTitle
        self.onRetry = onRetry
    }

    public var body: some View {
        ContentUnavailableView {
            Label("Something went wrong", systemImage: "exclamationmark.triangle")
        } description: {
            Text(message)
        } actions: {
            Button(retryTitle, action: onRetry)
                .buttonStyle(.borderedProminent)
        }
    }
}

#Preview {
    ErrorStateView(message: "We couldn't reach the server.") {}
}
