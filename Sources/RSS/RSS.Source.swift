public import IETF_RFC_3986

extension RSS {

    public struct Source: Hashable, Sendable {
        public let url: IETF.RFC.`3986`.URI
        public let value: String

        public init(url: IETF.RFC.`3986`.URI, value: String) {
            self.url = url
            self.value = value
        }
    }
}
