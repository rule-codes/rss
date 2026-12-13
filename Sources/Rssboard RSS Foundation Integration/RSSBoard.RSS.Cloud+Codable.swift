import IETF_RFC_1123
import IETF_RFC_1123_Foundation_Integration
import IETF_RFC_3986
import IETF_RFC_3986_Foundation_Integration
public import Rssboard_RSS

private typealias CloudProtocol = RSSBoard.RSS.Cloud.`Protocol`

extension RSSBoard.RSS.Cloud: Encodable, Decodable {

    enum CodingKeys: String, CodingKey {
        case domain
        case port
        case path
        case registerProcedure
        case `protocol`
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.init(
            domain: try container.decode(IETF.RFC.`1123`.Domain.self, forKey: .domain),
            port: try container.decode(IETF.RFC.`3986`.URI.Port.self, forKey: .port),
            path: try container.decode(IETF.RFC.`3986`.URI.Path.self, forKey: .path),
            registerProcedure: try container.decode(String.self, forKey: .registerProcedure),
            protocol: try container.decode(CloudProtocol.self, forKey: .protocol)
        )
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(domain, forKey: .domain)
        try container.encode(port, forKey: .port)
        try container.encode(path, forKey: .path)
        try container.encode(registerProcedure, forKey: .registerProcedure)
        try container.encode(self.protocol, forKey: .protocol)
    }
}
