extension RSSBoard.RSS.Category {

    public struct Taxonomy: Hashable, Sendable {

        public let value: String

        public init(_ value: String) {
            self.value = value
        }
    }
}

extension RSSBoard.RSS.Category.Taxonomy: ExpressibleByStringLiteral {

    public init(stringLiteral value: String) {
        self.init(value)
    }
}

extension RSSBoard.RSS.Category.Taxonomy: CustomStringConvertible {

    public var description: String {
        value
    }
}
