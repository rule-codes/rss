public import IETF_RFC_3986
public import IETF_RFC_5322

extension RSSBoard.RSS {

    public struct Item: Hashable, Sendable {

        public let title: String?
        public let description: String?

        public let link: IETF.RFC.`3986`.URI?
        public let author: String?
        public let categories: [Category]
        public let comments: IETF.RFC.`3986`.URI?
        public let enclosure: Enclosure?
        public let guid: GUID?
        public let pubDate: IETF.RFC.`5322`.DateTime?
        public let source: Source?

        public init(
            title: String? = nil,
            description: String? = nil,
            link: IETF.RFC.`3986`.URI? = nil,
            author: String? = nil,
            categories: [Category] = [],
            comments: IETF.RFC.`3986`.URI? = nil,
            enclosure: Enclosure? = nil,
            guid: GUID? = nil,
            pubDate: IETF.RFC.`5322`.DateTime? = nil,
            source: Source? = nil
        ) throws(Error) {

            guard title != nil || description != nil else {
                throw .itemRequiresTitleOrDescription
            }

            self.title = title
            self.description = description
            self.link = link
            self.author = author
            self.categories = categories
            self.comments = comments
            self.enclosure = enclosure
            self.guid = guid
            self.pubDate = pubDate
            self.source = source
        }

        @_disfavoredOverload
        public init<L: IETF.RFC.`3986`.URI.Representable, C: IETF.RFC.`3986`.URI.Representable>(
            title: String? = nil,
            description: String? = nil,
            link: L? = IETF.RFC.`3986`.URI?.none,
            author: String? = nil,
            categories: [Category] = [],
            comments: C? = IETF.RFC.`3986`.URI?.none,
            enclosure: Enclosure? = nil,
            guid: GUID? = nil,
            pubDate: IETF.RFC.`5322`.DateTime? = nil,
            source: Source? = nil
        ) throws(Error) {
            try self.init(
                title: title,
                description: description,
                link: link?.uri,
                author: author,
                categories: categories,
                comments: comments?.uri,
                enclosure: enclosure,
                guid: guid,
                pubDate: pubDate,
                source: source
            )
        }
    }
}
