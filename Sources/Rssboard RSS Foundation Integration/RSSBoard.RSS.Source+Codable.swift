internal import IETF_RFC_3986
import IETF_RFC_3986_Foundation_Integration
public import Rssboard_RSS

extension RSSBoard.RSS.Source: Encodable, Decodable {

    enum CodingKeys: String, CodingKey {
        case url
        case value
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.init(
            url: try container.decode(IETF.RFC.`3986`.URI.self, forKey: .url),
            value: try container.decode(String.self, forKey: .value)
        )
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(url, forKey: .url)
        try container.encode(value, forKey: .value)
    }
}
