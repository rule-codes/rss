extension RSS {

    public struct Hour: Hashable, Sendable, Comparable {
        public let value: Int

        public init?(_ value: some BinaryInteger) {
            guard value >= 0, value <= 23 else { return nil }
            self.value = Int(value)
        }
    }
}

extension RSS.Hour {
    public static func < (lhs: RSS.Hour, rhs: RSS.Hour) -> Bool {
        lhs.value < rhs.value
    }
}

extension RSS.Hour: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        guard let hour = RSS.Hour(value) else {
            preconditionFailure("Hour must be 0-23, got \(value)")
        }
        self = hour
    }
}
