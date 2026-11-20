import Testing
import VulykKit
@testable import DemoApp

@MainActor
@Suite struct DemoAppTests {
    @Test func manifestIsLocalized() {
        let manifest = DemoAppModule.manifest
        #expect(!manifest.name.isEmpty)
        #expect(manifest.name != "demo.name")
    }
}
