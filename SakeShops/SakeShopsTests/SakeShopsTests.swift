//
//  SakeShopsTests.swift
//  SakeShopsTests
//
//  Verifies the app's composition root assembles a working object graph end to
//  end — bundled JSON → repository → use case → view model — exercising the real
//  wiring the app ships with.
//

import Testing
import SakeShopsFeature
@testable import SakeShops

@MainActor
struct SakeShopsCompositionTests {

    @Test("Composition root loads all bundled shops into the list view model")
    func compositionLoadsBundledShops() async {
        let viewModel = AppComposition.makeShopListViewModel()

        await viewModel.onAppear()

        guard case let .loaded(shops) = viewModel.state else {
            Issue.record("Expected .loaded, got \(viewModel.state)")
            return
        }
        #expect(shops.count == 10)
    }
}
