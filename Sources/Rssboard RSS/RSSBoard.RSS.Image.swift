public import Cardinal
public import IETF_RFC_3986

extension RSSBoard.RSS {

    public struct Image: Hashable, Sendable {
        public let url: IETF.RFC.`3986`.URI
        public let title: String
        public let link: IETF.RFC.`3986`.URI
        public let width: Int?
        public let height: Int?
        public let description: String?

        public init(
            url: IETF.RFC.`3986`.URI,
            title: String,
            link: IETF.RFC.`3986`.URI,
            width: Cardinal? = nil,
            height: Cardinal? = nil,
            description: String? = nil
        ) throws(Error) {
            let width = width.map { Int(clamping: $0) }
            let height = height.map { Int(clamping: $0) }
            if let width, width > 144 {
                throw .imageWidthExceedsMaximum(width)
            }
            if let height, height > 400 {
                throw .imageHeightExceedsMaximum(height)
            }

            self.url = url
            self.title = title
            self.link = link
            self.width = width
            self.height = height
            self.description = description
        }

        @_disfavoredOverload
        public init<U: IETF.RFC.`3986`.URI.Representable, L: IETF.RFC.`3986`.URI.Representable>(
            url: U,
            title: String,
            link: L,
            width: Cardinal? = nil,
            height: Cardinal? = nil,
            description: String? = nil
        ) throws(Error) {
            try self.init(
                url: url.uri,
                title: title,
                link: link.uri,
                width: width,
                height: height,
                description: description
            )
        }
    }
}
