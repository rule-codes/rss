#if W3CXML
    import IETF_RFC_1123
    import IETF_RFC_5322
    import IETF_RFC_5646
    import RSS
    import RSS_XML
    import Testing
    import IETF_RFC_3986
    import W3C_XML

    enum `XML Tests` {}

    extension `XML Tests` {
        @Suite struct `An RSS channel written as XML` {
            func channel() throws -> RSS.Channel {
                RSS.Channel(
                    title: "Wetten & regels",
                    link: try IETF.RFC.`3986`.URI("https://feed.rule.law/nl"),
                    description: "What changes in Dutch law",
                    categories: [RSS.Category(domain: "https://rule.law/series", value: "stb")],
                    skip: .init(hours: Set([3, 1].compactMap { RSS.Hour($0) })),
                    items: [
                        try RSS.Item(
                            title: "Staatsblad 2026, 368",
                            link: try IETF.RFC.`3986`.URI("https://zoek.officielebekendmakingen.nl/stb-2026-368"),
                            enclosure: RSS.Enclosure(url: try IETF.RFC.`3986`.URI("https://example.org/stb-2026-368.pdf"), length: 1024, type: "application/pdf"),
                            guid: try RSS.GUID("stb-2026-368", isPermaLink: false),
                            pubDate: try IETF.RFC.`5322`.DateTime(year: 2026, month: 11, day: 5)
                        )
                    ]
                )
            }

            func parsed() throws -> W3C.XML.Element {
                try W3C.XML.Document(W3C.XML.Document(try channel()).encode()).root
            }

            @Test func `the document is an rss element of version 2.0 holding one channel`() throws {
                let root = try parsed()
                #expect(root.name.local == "rss")
                #expect(root.attributes.first { $0.name.local == "version" }?.value == "2.0")
                #expect(root.children.map(\.name.local) == ["channel"])
            }

            @Test func `the channel's required elements come first and text survives escaping`() throws {
                let channel = try #require(try parsed().children.first)
                #expect(channel.children.prefix(3).map(\.name.local) == ["title", "link", "description"])
                #expect(channel.children.first?.textContent == "Wetten & regels")
                #expect(channel.children.first { $0.name.local == "category" }?.attributes.first?.value == "https://rule.law/series")
            }

            @Test func `each optional element is written when present`() throws {
                let link = try IETF.RFC.`3986`.URI("https://example.org/a")
                let date = try IETF.RFC.`5322`.DateTime(year: 2026, month: 11, day: 5)
                let full = RSS.Channel(
                    title: "T",
                    link: link,
                    description: "D",
                    language: try IETF.RFC.`5646`.Tag("nl"),
                    copyright: "C",
                    managingEditor: "editor@example.org",
                    technicalContact: "webmaster@example.org",
                    published: date,
                    built: date,
                    categories: ["News"],
                    generator: "G",
                    docs: link,
                    cloud: RSS.Cloud(
                        domain: try IETF.RFC.`1123`.Domain("rpc.example.org"),
                        port: 80,
                        path: try IETF.RFC.`3986`.URI.Path("/RPC2"),
                        registerProcedure: "pingMe",
                        protocol: .httpPost
                    ),
                    ttl: 60,
                    image: try RSS.Image(url: link, title: "Logo", link: link, width: 88, height: 31, description: "The logo"),
                    textInput: RSS.Text.Input(title: "Search", description: "Search the feed", name: "q", link: link),
                    skip: .init(days: [.sunday]),
                    items: [
                        try RSS.Item(
                            title: "I",
                            description: "Body",
                            author: "author@example.org",
                            categories: ["Law"],
                            comments: link,
                            source: RSS.Source(url: link, value: "Elsewhere")
                        )
                    ]
                )
                let root = try W3C.XML.Document(W3C.XML.Document(full).encode()).root
                let channel = try #require(root.children.first)

                #expect(
                    channel.children.map(\.name.local) == [
                        "title", "link", "description", "language", "copyright", "managingEditor", "webMaster", "pubDate", "lastBuildDate",
                        "category", "generator", "docs", "cloud", "ttl", "image", "textInput", "skipDays", "item",
                    ]
                )
                let child = { (name: String) in channel.children.first { $0.name.local == name } }
                #expect(child("language")?.textContent == "nl")
                #expect(child("ttl")?.textContent == "60")
                #expect(child("cloud")?.attributes.map(\.value) == ["rpc.example.org", "80", "/RPC2", "pingMe", "http-post"])
                #expect(child("image")?.children.map(\.name.local) == ["url", "title", "link", "width", "height", "description"])
                #expect(child("textInput")?.children.map(\.name.local) == ["title", "description", "name", "link"])
                #expect(child("skipDays")?.children.map(\.textContent) == ["Sunday"])
                #expect(child("item")?.children.map(\.name.local) == ["title", "description", "author", "category", "comments", "source"])
            }

            @Test func `skipped hours are written in order`() throws {
                let channel = try #require(try parsed().children.first)
                let hours = channel.children.first { $0.name.local == "skipHours" }?.children.map(\.textContent)
                #expect(hours == ["1", "3"])
            }

            @Test func `an item carries its guid's permalink flag, its enclosure and an RFC 5322 date`() throws {
                let item = try #require(try parsed().children.first?.children.first { $0.name.local == "item" })
                let guid = try #require(item.children.first { $0.name.local == "guid" })
                #expect(guid.textContent == "stb-2026-368")
                #expect(guid.attributes.first { $0.name.local == "isPermaLink" }?.value == "false")
                #expect(item.children.first { $0.name.local == "enclosure" }?.attributes.map(\.value) == ["https://example.org/stb-2026-368.pdf", "1024", "application/pdf"])
                #expect(item.children.first { $0.name.local == "pubDate" }?.textContent == (try IETF.RFC.`5322`.DateTime(year: 2026, month: 11, day: 5)).description)
            }
        }
    }

#endif
