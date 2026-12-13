internal import IETF_RFC_3986
import IETF_RFC_3986_Foundation_Integration
internal import IETF_RFC_5322
import IETF_RFC_5322_Foundation_Integration
import IETF_RFC_5646
public import Rssboard_RSS

extension RSSBoard.RSS.Channel: Encodable, Decodable {

    enum CodingKeys: String, CodingKey {
        case title
        case link
        case description
        case language
        case copyright
        case managingEditor
        case technicalContact = "webMaster"
        case pubDate
        case lastBuildDate
        case categories
        case generator
        case docs
        case cloud
        case ttl
        case image
        case textInput
        case skipHours
        case skipDays
        case items
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let language: IETF.RFC.`5646`.Tag?
        do {
            language = try container.decodeIfPresent(IETF.RFC.`5646`.Tag.self, forKey: .language)
        } catch {
            language = nil
        }
        self.init(
            title: try container.decode(String.self, forKey: .title),
            link: try container.decode(IETF.RFC.`3986`.URI.self, forKey: .link),
            description: try container.decode(String.self, forKey: .description),
            language: language,
            copyright: try container.decodeIfPresent(String.self, forKey: .copyright),
            managingEditor: try container.decodeIfPresent(String.self, forKey: .managingEditor),
            technicalContact: try container.decodeIfPresent(String.self, forKey: .technicalContact),
            pubDate: try container.decodeIfPresent(IETF.RFC.`5322`.DateTime.self, forKey: .pubDate),
            lastBuildDate: try container.decodeIfPresent(
                IETF.RFC.`5322`.DateTime.self,
                forKey: .lastBuildDate
            ),
            categories: try container.decodeIfPresent([RSSBoard.RSS.Category].self, forKey: .categories)
                ?? [],
            generator: try container.decodeIfPresent(String.self, forKey: .generator),
            docs: try container.decodeIfPresent(IETF.RFC.`3986`.URI.self, forKey: .docs),
            cloud: try container.decodeIfPresent(RSSBoard.RSS.Cloud.self, forKey: .cloud),
            ttl: try container.decodeIfPresent(UInt.self, forKey: .ttl).map { Cardinal($0) },
            image: try container.decodeIfPresent(RSSBoard.RSS.Image.self, forKey: .image),
            textInput: try container.decodeIfPresent(RSSBoard.RSS.TextInput.self, forKey: .textInput),
            skipHours: try container.decodeIfPresent(Set<RSSBoard.RSS.Hour>.self, forKey: .skipHours),
            skipDays: try container.decodeIfPresent([RSSBoard.RSS.Weekday].self, forKey: .skipDays),
            items: try container.decodeIfPresent([RSSBoard.RSS.Item].self, forKey: .items) ?? []
        )
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(title, forKey: .title)
        try container.encode(link, forKey: .link)
        try container.encode(description, forKey: .description)
        try container.encodeIfPresent(language, forKey: .language)
        try container.encodeIfPresent(copyright, forKey: .copyright)
        try container.encodeIfPresent(managingEditor, forKey: .managingEditor)
        try container.encodeIfPresent(technicalContact, forKey: .technicalContact)
        try container.encodeIfPresent(pubDate, forKey: .pubDate)
        try container.encodeIfPresent(lastBuildDate, forKey: .lastBuildDate)
        try container.encode(categories, forKey: .categories)
        try container.encodeIfPresent(generator, forKey: .generator)
        try container.encodeIfPresent(docs, forKey: .docs)
        try container.encodeIfPresent(cloud, forKey: .cloud)
        try container.encodeIfPresent(ttl, forKey: .ttl)
        try container.encodeIfPresent(image, forKey: .image)
        try container.encodeIfPresent(textInput, forKey: .textInput)
        try container.encodeIfPresent(skipHours, forKey: .skipHours)
        try container.encodeIfPresent(skipDays, forKey: .skipDays)
        try container.encode(items, forKey: .items)
    }
}
