//
//  SakeShopsUITests.swift
//  SakeShopsUITests
//
//  End-to-end UI test of the core flow: the list loads and tapping a shop opens
//  its detail screen, which exposes the website action.
//

import XCTest

final class SakeShopsUITests: XCTestCase {

    /// Mirrors `SakeShopsFeature.AccessibilityIdentifier` (UI test targets do not
    /// link the app's modules, so the literals are duplicated here intentionally).
    private enum Identifier {
        static let shopRow = "sakeShopRow"
        static let visitWebsiteButton = "visitWebsiteButton"
    }

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testTappingShopOpensDetail() throws {
        let app = XCUIApplication()
        app.launch()

        // The list should render at least one shop row.
        let firstRow = app.descendants(matching: .any)
            .matching(identifier: Identifier.shopRow)
            .firstMatch
        XCTAssertTrue(firstRow.waitForExistence(timeout: 10), "Expected the shop list to load a row")

        firstRow.tap()

        // The highest-rated shop (shown first) has a website, so its detail
        // screen should present the "Visit Website" action.
        let websiteButton = app.buttons[Identifier.visitWebsiteButton]
        XCTAssertTrue(websiteButton.waitForExistence(timeout: 5), "Expected the detail screen to show the website button")
    }
}
