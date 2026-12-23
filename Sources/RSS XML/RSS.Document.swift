#if W3CXML
    public import RSS
    public import W3C_XML

    extension RSS {

        public struct Document: Hashable, Sendable {

            public let version: Version

            public let channel: Channel

            public init(version: Version = .v2_0, channel: Channel) {
                self.version = version
                self.channel = channel
            }
        }
    }

    extension RSS.Document {

        public init(_ document: W3C.XML.Document, report: inout RSS.Parse.Report) throws(RSS.Parse.Error) {
            var part = try RSS.Parse.Part(document.root, "rss", once: ["channel"])
            self.init(
                version: try part.attribute("version") { RSS.Version(rawValue: $0) },
                channel: try part.required("channel", RSS.Channel.init(_:report:))
            )
            report.append(part.report)
        }
    }
#endif
