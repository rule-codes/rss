public import Cardinal
public import IETF_RFC_3986
public import IETF_RFC_5322
public import IETF_RFC_5646

extension RSS {

    public struct Channel: Hashable, Sendable {

        public let title: String
        public let link: IETF.RFC.`3986`.URI
        public let description: String

        public let language: IETF.RFC.`5646`.Tag?
        public let copyright: String?
        public let managingEditor: String?
        public let technicalContact: String?
        public let published: IETF.RFC.`5322`.DateTime?
        public let built: IETF.RFC.`5322`.DateTime?
        public let categories: [Category]
        public let generator: String?
        public let docs: IETF.RFC.`3986`.URI?
        public let cloud: Cloud?
        public let ttl: Int?
        public let image: Image?
        public let textInput: Text.Input?
        public let skip: Skip?

        public let items: [Item]

        @_disfavoredOverload
        public init(
            title: String,
            link: IETF.RFC.`3986`.URI,
            description: String,
            language: IETF.RFC.`5646`.Tag? = nil,
            copyright: String? = nil,
            managingEditor: String? = nil,
            technicalContact: String? = nil,
            published: IETF.RFC.`5322`.DateTime? = nil,
            built: IETF.RFC.`5322`.DateTime? = nil,
            categories: [Category] = [],
            generator: String? = nil,
            docs: IETF.RFC.`3986`.URI? = nil,
            cloud: Cloud? = nil,
            ttl: Cardinal? = nil,
            image: Image? = nil,
            textInput: Text.Input? = nil,
            skip: Skip? = nil,
            items: [Item] = []
        ) {
            self.title = title
            self.link = link
            self.description = description
            self.language = language
            self.copyright = copyright
            self.managingEditor = managingEditor
            self.technicalContact = technicalContact
            self.published = published
            self.built = built
            self.categories = categories
            self.generator = generator
            self.docs = docs
            self.cloud = cloud
            self.ttl = ttl.map { Int(clamping: $0) }
            self.image = image
            self.textInput = textInput
            self.skip = skip
            self.items = items
        }

        @_disfavoredOverload
        public init<L: IETF.RFC.`3986`.URI.Representable, D: IETF.RFC.`3986`.URI.Representable>(
            title: String,
            link: L,
            description: String,
            language: IETF.RFC.`5646`.Tag? = nil,
            copyright: String? = nil,
            managingEditor: String? = nil,
            technicalContact: String? = nil,
            published: IETF.RFC.`5322`.DateTime? = nil,
            built: IETF.RFC.`5322`.DateTime? = nil,
            categories: [Category] = [],
            generator: String? = nil,
            docs: D? = IETF.RFC.`3986`.URI?.none,
            cloud: Cloud? = nil,
            ttl: Cardinal? = nil,
            image: Image? = nil,
            textInput: Text.Input? = nil,
            skip: Skip? = nil,
            items: [Item] = []
        ) {
            self.init(
                title: title,
                link: link.uri,
                description: description,
                language: language,
                copyright: copyright,
                managingEditor: managingEditor,
                technicalContact: technicalContact,
                published: published,
                built: built,
                categories: categories,
                generator: generator,
                docs: docs?.uri,
                cloud: cloud,
                ttl: ttl,
                image: image,
                textInput: textInput,
                skip: skip,
                items: items
            )
        }
    }
}
