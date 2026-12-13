internal import IETF_RFC_3986
import IETF_RFC_3986_Foundation_Integration
public import Rssboard_RSS

extension RSSBoard.RSS.Image: Encodable, Decodable {

    enum CodingKeys: String, CodingKey {
        case url
        case title
        case link
        case width
        case height
        case description
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        try self.init(
            url: try container.decode(IETF.RFC.`3986`.URI.self, forKey: .url),
            title: try container.decode(String.self, forKey: .title),
            link: try container.decode(IETF.RFC.`3986`.URI.self, forKey: .link),
            width: try container.decodeIfPresent(UInt.self, forKey: .width).map { Cardinal($0) },
            height: try container.decodeIfPresent(UInt.self, forKey: .height).map { Cardinal($0) },
            description: try container.decodeIfPresent(String.self, forKey: .description)
        )
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(url, forKey: .url)
        try container.encode(title, forKey: .title)
        try container.encode(link, forKey: .link)
        try container.encodeIfPresent(width, forKey: .width)
        try container.encodeIfPresent(height, forKey: .height)
        try container.encodeIfPresent(description, forKey: .description)
    }
}
