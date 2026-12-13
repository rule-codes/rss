public import IETF_RFC_3986

extension RSSBoard.RSS {

    public struct Source: Hashable, Sendable {
        public let url: IETF.RFC.`3986`.URI
        public let value: String

        public init(url: IETF.RFC.`3986`.URI, value: String) {
            self.url = url
            self.value = value
        }

        @_disfavoredOverload
        public init<T: IETF.RFC.`3986`.URI.Representable>(url: T, value: String) {
            self.init(url: url.uri, value: value)
        }
    }
}
