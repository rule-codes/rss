extension RSS {

    public struct Hour: Hashable, Sendable, Comparable {
        public let value: Int

        public init?(_ value: some BinaryInteger) {
            guard value >= 0, value <= 23 else { return nil }
            self.value = Int(truncatingIfNeeded: value)
        }
    }
}

extension RSS.Hour {
    public static func < (lhs: RSS.Hour, rhs: RSS.Hour) -> Bool {
        lhs.value < rhs.value
    }
}
