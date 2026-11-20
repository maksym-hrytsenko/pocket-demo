import Testing
import PocketKit
@testable import DemoApp

@MainActor
@Suite struct DemoAppTests {
    @Test func manifestIsLocalized() {
        let manifest = DemoAppModule.manifest
        #expect(!manifest.name.isEmpty)
        #expect(manifest.name != "demo.name")
        #expect(manifest.settings.map(\.key) == ["step", "haptics"])
    }

    @Test func counterStaysInRange() {
        var counter = DemoCounter(value: 995)
        counter.increment(by: 10)
        #expect(counter.value == DemoCounter.range.upperBound)
        counter = DemoCounter(value: -2000)
        #expect(counter.value == DemoCounter.range.lowerBound)
        counter.decrement(by: 3)
        #expect(counter.value == DemoCounter.range.lowerBound)
    }
}
