import Foundation

/// Pure counter logic, kept apart from the view so it is easy to test.
struct DemoCounter: Equatable {
    static let range = -999...999

    private(set) var value: Int

    init(value: Int = 0) {
        self.value = min(max(value, Self.range.lowerBound), Self.range.upperBound)
    }

    mutating func increment(by step: Int) {
        value = min(value + step, Self.range.upperBound)
    }

    mutating func decrement(by step: Int) {
        value = max(value - step, Self.range.lowerBound)
    }
}
