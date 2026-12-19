extension RSS.Channel {

    public struct Skip: Hashable, Sendable {
        public let hours: Set<RSS.Hour>?
        public let days: [RSS.Weekday]?

        public init(hours: Set<RSS.Hour>? = nil, days: [RSS.Weekday]? = nil) {
            self.hours = hours
            self.days = days
        }
    }
}
