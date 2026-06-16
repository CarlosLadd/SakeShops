import Foundation
import Testing
@testable import SakeShopsFeature

@MainActor
@Suite("SakeShopDetailViewModel")
struct SakeShopDetailViewModelTests {
    @Test("Prefers the supplied maps link when present")
    func prefersSuppliedMapsLink() {
        let mapsURL = URL(string: "https://maps.example.com/endo")!
        let sut = SakeShopDetailViewModel(shop: SakeShopStub.make(googleMapsURL: mapsURL))

        #expect(sut.mapsURL == mapsURL)
    }

    @Test("Falls back to an Apple Maps query built from coordinates")
    func fallsBackToCoordinates() throws {
        let sut = SakeShopDetailViewModel(
            shop: SakeShopStub.make(googleMapsURL: nil, latitude: 36.64, longitude: 138.18)
        )

        let url = try #require(sut.mapsURL)
        #expect(url.absoluteString.contains("maps.apple.com"))
        #expect(url.absoluteString.contains("36.64,138.18"))
    }

    @Test("Tapping website presents the website URL")
    func tappingWebsitePresentsURL() {
        let website = URL(string: "https://endo.example.com")!
        let sut = SakeShopDetailViewModel(shop: SakeShopStub.make(websiteURL: website))

        #expect(sut.hasWebsite)
        #expect(sut.presentedWebsite == nil)

        sut.didTapWebsite()

        #expect(sut.presentedWebsite?.url == website)
    }

    @Test("Has no website action when the shop has no website")
    func noWebsiteWhenAbsent() {
        let sut = SakeShopDetailViewModel(shop: SakeShopStub.make(websiteURL: nil))

        sut.didTapWebsite()

        #expect(sut.hasWebsite == false)
        #expect(sut.presentedWebsite == nil)
    }
}
