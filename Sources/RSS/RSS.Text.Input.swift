public import IETF_RFC_3986

extension RSS.Text {

    public struct Input: Hashable, Sendable {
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
    }
}
