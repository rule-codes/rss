public import IETF_RFC_3986

extension RSSBoard.RSS {

    public struct TextInput: Hashable, Sendable {
        public let title: String
        public let description: String
        public let name: String
        public let link: IETF.RFC.`3986`.URI

        public init(title: String, description: String, name: String, link: IETF.RFC.`3986`.URI) {
            self.title = title
            self.description = description
            self.name = name
            self.link = link
        }

        @_disfavoredOverload
        public init<T: IETF.RFC.`3986`.URI.Representable>(title: String, description: String, name: String, link: T) {
            self.init(title: title, description: description, name: name, link: link.uri)
        }
    }
}
