internal import IETF_RFC_3986
import IETF_RFC_3986_Foundation_Integration
internal import IETF_RFC_5322
import IETF_RFC_5322_Foundation_Integration
import IETF_RFC_5646
public import RSS

extension RSS.Channel: Encodable, Decodable {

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
        let skipHours = try container.decodeIfPresent(Set<RSS.Hour>.self, forKey: .skipHours)
        let skipDays = try container.decodeIfPresent([RSS.Weekday].self, forKey: .skipDays)
        let skip = (skipHours == nil && skipDays == nil) ? nil : RSS.Channel.Skip(hours: skipHours, days: skipDays)
        self.init(
            title: try container.decode(String.self, forKey: .title),
            link: try container.decode(IETF.RFC.`3986`.URI.self, forKey: .link),
            description: try container.decode(String.self, forKey: .description),
            language: language,
            copyright: try container.decodeIfPresent(String.self, forKey: .copyright),
            managingEditor: try container.decodeIfPresent(String.self, forKey: .managingEditor),
            technicalContact: try container.decodeIfPresent(String.self, forKey: .technicalContact),
            published: try container.decodeIfPresent(IETF.RFC.`5322`.DateTime.self, forKey: .pubDate),
            built: try container.decodeIfPresent(
                IETF.RFC.`5322`.DateTime.self,
                forKey: .lastBuildDate
            ),
            categories: try container.decodeIfPresent([RSS.Category].self, forKey: .categories)
                ?? [],
            generator: try container.decodeIfPresent(String.self, forKey: .generator),
            docs: try container.decodeIfPresent(IETF.RFC.`3986`.URI.self, forKey: .docs),
            cloud: try container.decodeIfPresent(RSS.Cloud.self, forKey: .cloud),
            ttl: try container.decodeIfPresent(UInt.self, forKey: .ttl).map { Cardinal($0) },
            image: try container.decodeIfPresent(RSS.Image.self, forKey: .image),
            textInput: try container.decodeIfPresent(RSS.Text.Input.self, forKey: .textInput),
            skip: skip,
            items: try container.decodeIfPresent([RSS.Item].self, forKey: .items) ?? []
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
        try container.encodeIfPresent(published, forKey: .pubDate)
        try container.encodeIfPresent(built, forKey: .lastBuildDate)
        try container.encode(categories, forKey: .categories)
        try container.encodeIfPresent(generator, forKey: .generator)
        try container.encodeIfPresent(docs, forKey: .docs)
        try container.encodeIfPresent(cloud, forKey: .cloud)
        try container.encodeIfPresent(ttl, forKey: .ttl)
        try container.encodeIfPresent(image, forKey: .image)
        try container.encodeIfPresent(textInput, forKey: .textInput)
        try container.encodeIfPresent(skip?.hours, forKey: .skipHours)
        try container.encodeIfPresent(skip?.days, forKey: .skipDays)
        try container.encode(items, forKey: .items)
    }
}
