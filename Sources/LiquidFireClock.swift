import Foundation

enum LiquidFireClock {
    static let epoch = Date()

    static func elapsed(at date: Date) -> Double {
        max(0, date.timeIntervalSince(epoch))
    }
}
