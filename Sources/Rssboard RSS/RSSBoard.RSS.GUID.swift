public import IETF_RFC_3986

extension RSSBoard.RSS {

    public struct GUID: Hashable, Sendable {
        public let value: String
        public let isPermaLink: Bool

        public init(_ value: String, isPermaLink: Bool = true) throws(Error) {

            if isPermaLink {
                let uri: IETF.RFC.`3986`.URI?
                do throws(IETF.RFC.`3986`.Error) {
                    uri = try IETF.RFC.`3986`.URI(value)
                } catch {
                    uri = nil
                }
                guard let uri, uri.scheme != nil else {
                    throw Error.invalidPermalink(value)
                }
            }

            self.value = value
            self.isPermaLink = isPermaLink
        }

        public init(uri: IETF.RFC.`3986`.URI) {
            self.value = uri.value
            self.isPermaLink = true
        }

        private init(_ value: String, _ isPermaLink: Bool, unchecked: Void) {
            self.value = value
            self.isPermaLink = isPermaLink
        }
    }
}

extension RSSBoard.RSS.GUID {

    static func makeUnchecked(_ value: String, isPermaLink: Bool = true) -> RSSBoard.RSS.GUID {
        RSSBoard.RSS.GUID(value, isPermaLink, unchecked: ())
    }
}

extension RSSBoard.RSS.GUID: ExpressibleByStringLiteral {

    public init(stringLiteral value: String) {
        self = RSSBoard.RSS.GUID.makeUnchecked(value, isPermaLink: true)
    }
}
