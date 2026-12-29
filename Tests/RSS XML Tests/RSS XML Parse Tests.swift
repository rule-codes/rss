#if W3CXML
    import IETF_RFC_1123
    import IETF_RFC_3986
    import IETF_RFC_5322
    import IETF_RFC_5646
    import RSS
    import RSS_XML
    import Testing
    import W3C_XML

    @Suite struct `RSS XML Parse Tests` {

        static let link = "https://example.org/a"

        func uri(_ text: String = Self.link) throws -> IETF.RFC.`3986`.URI { try IETF.RFC.`3986`.URI(text) }

        func element(_ xml: String) throws -> W3C.XML.Element { try W3C.XML.Document(xml).root }

        func returns<Value: Equatable>(
            _ value: Value,
            _ write: (Value) -> W3C.XML.Element,
            read: (W3C.XML.Element, inout RSS.Parse.Report) throws -> Value
        ) throws {
            var report = RSS.Parse.Report()
            let bytes = try W3C.XML.Document(root: write(value)).encode()
            #expect(try read(W3C.XML.Document(bytes).root, &report) == value)
            #expect(report == RSS.Parse.Report())
        }

        func channel(
            _ inner: String,
            root: String = "",
            namespaces: W3C.XML.Namespace.Processing = .checked
        ) throws -> (channel: RSS.Channel, report: RSS.Parse.Report) {
            var report = RSS.Parse.Report()
            let xml = """
                <rss version="2.0" \(root)><channel><title>T</title><link>\(Self.link)</link><description>D</description>\(inner)</channel></rss>
                """
            let document = try RSS.Document(W3C.XML.Document(xml, namespaces: namespaces), report: &report)
            return (document.channel, report)
        }

        func full() throws -> RSS.Channel {
            let date = try IETF.RFC.`5322`.DateTime(year: 2026, month: 11, day: 5, hour: 13, timezoneOffsetSeconds: 3600)
            return RSS.Channel(
                title: "Wetten & <regels>",
                link: try uri(),
                description: " kept as written ",
                language: try IETF.RFC.`5646`.Tag("nl"),
                copyright: "C",
                managingEditor: "editor@example.org",
                technicalContact: "webmaster@example.org",
                published: date,
                built: date,
                categories: ["News", RSS.Category(domain: "https://example.org/series", value: "stb")],
                generator: "G",
                docs: try uri(),
                cloud: try cloud(),
                ttl: 60,
                image: try RSS.Image(url: try uri(), title: "Logo", link: try uri(), width: 144, height: 400, description: "The logo"),
                textInput: RSS.Text.Input(title: "Search", description: "Search the feed", name: "q", link: try uri()),
                skip: .init(hours: Set([0, 23].compactMap { RSS.Hour($0) }), days: [.sunday, .monday]),
                items: [try item(), try RSS.Item(description: "Only a description")]
            )
        }

        func cloud() throws -> RSS.Cloud {
            RSS.Cloud(
                domain: try IETF.RFC.`1123`.Domain("rpc.example.org"),
                port: 80,
                path: try IETF.RFC.`3986`.URI.Path("/RPC2"),
                registerProcedure: "pingMe",
                protocol: .soap11
            )
        }

        func item() throws -> RSS.Item {
            try RSS.Item(
                title: "I",
                description: "<p>Body</p>",
                link: try uri(),
                author: "author@example.org",
                categories: ["Law", "Tax"],
                comments: try uri(),
                enclosure: RSS.Enclosure(url: try uri(), length: 1024, type: "audio/mpeg"),
                guid: RSS.GUID(uri: try uri()),
                pubDate: try IETF.RFC.`5322`.DateTime(year: 2026, month: 11, day: 5),
                source: RSS.Source(url: try uri(), value: "Elsewhere")
            )
        }

        @Test func `a channel with every element returns equal`() throws {
            var report = RSS.Parse.Report()
            let channel = try full()
            #expect(try RSS.Channel(W3C.XML.Element(channel), report: &report) == channel)
        }

        @Test func `a channel with only the required elements returns equal`() throws {
            let channel = RSS.Channel(title: "", link: try uri(), description: "")
            var report = RSS.Parse.Report()
            #expect(try RSS.Channel(W3C.XML.Element(channel), report: &report) == channel)
        }

        @Test func `an item returns equal`() throws {
            try returns(try item(), W3C.XML.Element.init, read: { try RSS.Item($0, report: &$1) })
        }

        @Test func `a category returns equal with and without a domain`() throws {
            try returns(RSS.Category(domain: "d", value: " a & b "), W3C.XML.Element.init, read: { try RSS.Category($0, report: &$1) })
            try returns(RSS.Category(value: "News"), W3C.XML.Element.init, read: { try RSS.Category($0, report: &$1) })
        }

        @Test func `a cloud returns equal`() throws {
            try returns(try cloud(), W3C.XML.Element.init, read: { try RSS.Cloud($0, report: &$1) })
        }

        @Test func `an enclosure returns equal`() throws {
            let enclosure = RSS.Enclosure(url: try uri(), length: 12_216_320, type: "audio/mpeg")
            try returns(enclosure, W3C.XML.Element.init, read: { try RSS.Enclosure($0, report: &$1) })
        }

        @Test func `a guid returns equal, as a permalink and as any text`() throws {
            try returns(RSS.GUID(uri: try uri()), W3C.XML.Element.init, read: { try RSS.GUID($0, report: &$1) })
            try returns(try RSS.GUID(" any text ", isPermaLink: false), W3C.XML.Element.init, read: { try RSS.GUID($0, report: &$1) })
        }

        @Test func `an image returns equal`() throws {
            let image = try RSS.Image(url: try uri(), title: "Logo", link: try uri(), width: 88, height: 31, description: "The logo")
            try returns(image, W3C.XML.Element.init, read: { try RSS.Image($0, report: &$1) })
        }

        @Test func `a source returns equal`() throws {
            try returns(RSS.Source(url: try uri(), value: "Elsewhere"), W3C.XML.Element.init, read: { try RSS.Source($0, report: &$1) })
        }

        @Test func `a text input returns equal`() throws {
            let input = RSS.Text.Input(title: "Search", description: "Search the feed", name: "q", link: try uri())
            try returns(input, W3C.XML.Element.init, read: { try RSS.Text.Input($0, report: &$1) })
        }

        @Test(arguments: RSS.Version.allCases) func `a document returns equal in each version`(version: RSS.Version) throws {
            let document = RSS.Document(version: version, channel: try full())
            var report = RSS.Parse.Report()
            #expect(try RSS.Document(W3C.XML.Document(W3C.XML.Document(document).encode()), report: &report) == document)
            #expect(report == RSS.Parse.Report(items: [RSS.Parse.Report(), RSS.Parse.Report()]))
        }

        @Test func `the sample feed of the specification is read whole`() throws {
            var report = RSS.Parse.Report()
            let document = try RSS.Document(W3C.XML.Document(Self.sample), report: &report)
            let channel = document.channel
            #expect(document.version == .v2_0)
            #expect(report.omissions.isEmpty && report.extensions.isEmpty)
            #expect(channel.title == "Liftoff News")
            #expect(channel.link == "http://liftoff.msfc.nasa.gov/")
            #expect(channel.description == "Liftoff to Space Exploration.")
            #expect(channel.language == (try IETF.RFC.`5646`.Tag("en-us")))
            #expect(channel.published == (try IETF.RFC.`5322`.DateTime(year: 2003, month: 6, day: 10, hour: 4)))
            #expect(channel.built == (try IETF.RFC.`5322`.DateTime(year: 2003, month: 6, day: 10, hour: 9, minute: 41, second: 1)))
            #expect(channel.docs?.value == "http://blogs.law.harvard.edu/tech/rss")
            #expect(channel.generator == "Weblog Editor 2.0")
            #expect(channel.managingEditor == "editor@example.com")
            #expect(channel.technicalContact == "webmaster@example.com")
            #expect(channel.items.map(\.title) == ["Star City", nil, "The Engine That Does More", "Astronauts' Dirty Laundry"])
            #expect(channel.items.map { $0.guid?.value.suffix(8) } == ["#item573", "#item572", "#item571", "#item570"])
            #expect(channel.items.allSatisfy { $0.guid?.isPermaLink == true && $0.pubDate != nil })
            #expect(
                channel.items.first?.description
                    == #"How do Americans get ready to work with Russians aboard the International Space Station? They take a crash course in culture, language and protocol at Russia's <a href="http://howe.iki.rssi.ru/GCTC/gctc_e.htm">Star City</a>."#
            )
        }

        @Test(arguments: ["title", "link", "description"]) func `a channel without a required element is refused by its name`(name: String) throws {
            let kept = ["title", "link", "description"].filter { $0 != name }.map { "<\($0)>\(Self.link)</\($0)>" }.joined()
            let element = try element("<channel>\(kept)</channel>")
            var report = RSS.Parse.Report()
            #expect(throws: RSS.Parse.Error.missing(try W3C.XML.Name(name), in: "channel")) {
                try RSS.Channel(element, report: &report)
            }
            #expect(report == RSS.Parse.Report())
        }

        @Test func `a channel whose link is no address is refused`() throws {
            let element = try element("<channel><title>T</title><link>no address</link><description>D</description></channel>")
            var report = RSS.Parse.Report()
            #expect(throws: RSS.Parse.Error.unreadable("link", text: "no address")) { try RSS.Channel(element, report: &report) }
        }

        @Test func `a document is refused for another root, no version, another version or no channel`() throws {
            let cases: [(String, RSS.Parse.Error)] = [
                ("<feed/>", .unexpected("feed", expected: "rss")),
                ("<rss><channel/></rss>", .attribute("version", of: "rss", value: nil)),
                (#"<rss version="3.0"><channel/></rss>"#, .attribute("version", of: "rss", value: "3.0")),
                (#"<rss version="2.0"/>"#, .missing("channel", in: "rss")),
            ]
            for (xml, error) in cases {
                let document = try W3C.XML.Document(xml)
                var report = RSS.Parse.Report()
                #expect(throws: error) { try RSS.Document(document, report: &report) }
            }
        }

        @Test func `an optional element that cannot be read is left out and reported`() throws {
            let (channel, report) = try channel(
                """
                <pubDate>yesterday</pubDate><ttl>-1</ttl><language>?</language><rating>r</rating><title>Again</title>
                <cloud domain="rpc.example.org" port="99999" path="/" registerProcedure="" protocol="soap"/>
                <image><url>\(Self.link)</url><title>T</title><link>\(Self.link)</link><width>145</width></image>
                <skipHours><hour>24</hour><hour> 5 </hour></skipHours><skipDays><day>Someday</day><day>Friday</day></skipDays>
                """
            )
            #expect(channel.title == "T")
            #expect(channel.published == nil && channel.ttl == nil && channel.language == nil && channel.cloud == nil && channel.image == nil)
            #expect(channel.skip == .init(hours: Set([RSS.Hour(5)].compactMap { $0 }), days: [.friday]))
            #expect(report.omissions.count == 9)
            let reasons = Dictionary(report.omissions.map { ($0.element.name.local, $0.reason) }) { _, second in second }
            #expect(
                reasons == [
                    "pubDate": .error(.unreadable("pubDate", text: "yesterday")),
                    "ttl": .error(.unreadable("ttl", text: "-1")),
                    "language": .error(.unreadable("language", text: "?")),
                    "rating": .unknown,
                    "title": .repeated,
                    "cloud": .error(.attribute("port", of: "cloud", value: "99999")),
                    "image": .error(.refused("image", .imageWidthExceedsMaximum(145))),
                    "hour": .error(.unreadable("hour", text: "24")),
                    "day": .error(.unreadable("day", text: "Someday")),
                ]
            )
            #expect(report.omissions.first { $0.element.name.local == "hour" }?.parent == "skipHours")
        }

        @Test func `an item without title and description is left out and the reports stay with the items that are kept`() throws {
            let (channel, report) = try channel(
                """
                <item><title>First</title></item>
                <item><link>\(Self.link)</link></item>
                <item><title>Second</title><guid>42</guid><enclosure url="\(Self.link)" type="audio/mpeg"/></item>
                """
            )
            #expect(channel.items.map(\.title) == ["First", "Second"])
            #expect(report.omissions.map(\.reason) == [.error(.refused("item", .itemRequiresTitleOrDescription))])
            #expect(report.items.count == channel.items.count)
            #expect(report.items.first == RSS.Parse.Report())
            #expect(
                report.items.last?.omissions.map(\.reason) == [
                    .error(.attribute("length", of: "enclosure", value: nil)), .error(.refused("guid", .invalidPermalink("42"))),
                ]
            )
            #expect(report.items.last?.omissions.last?.element.textContent == "42")
        }

        @Test func `each part reports the elements it does not know`() throws {
            let inner = "<url>\(Self.link)</url><title>T</title><link>\(Self.link)</link><description>D</description><name>q</name>"
            let (channel, report) = try channel(
                """
                <category>News<x/></category>
                <cloud domain="rpc.example.org" port="80" path="/" registerProcedure="p" protocol="soap"><x/></cloud>
                <image>\(inner)<x/></image><textInput>\(inner)<x/></textInput>
                <item><title>I</title><enclosure url="\(Self.link)" length="1" type="t"><x/></enclosure>\
                <guid>\(Self.link)<x/></guid><source url="\(Self.link)">S<x/></source></item>
                """
            )
            #expect(channel.cloud != nil && channel.image != nil && channel.textInput != nil)
            let unknown = report.omissions.filter { $0.element.name.local == "x" }
            #expect(unknown.map(\.parent) == ["category", "cloud", "image", "textInput"])
            #expect(report.items.first?.omissions.map(\.parent) == ["enclosure", "guid", "source"])
            #expect(report.items.first?.omissions.allSatisfy { $0.reason == .unknown } == true)
        }

        @Test func `an element inside text is reported and the text is kept`() throws {
            let (channel, report) = try channel("<copyright>a<b>bold</b>c</copyright>")
            #expect(channel.copyright == "ac")
            #expect(report.omissions.map(\.parent) == ["copyright"])
            #expect(report.omissions.map(\.reason) == [.unknown])
        }

        @Test func `an element of another namespace is given with its namespace, by channel and by item`() throws {
            let podcast = "http://www.itunes.com/dtds/podcast-1.0.dtd"
            let atom = "http://www.w3.org/2005/Atom"
            let (channel, report) = try channel(
                """
                <itunes:title>Not the title</itunes:title><link xmlns="\(atom)" href="\(Self.link)"/>
                <item><title>I</title><itunes:duration>10:00</itunes:duration><undeclared:x/></item>
                """,
                root: #"xmlns:itunes="\#(podcast)""#,
                namespaces: .unchecked
            )
            #expect(channel.title == "T")
            #expect(report.omissions.isEmpty)
            #expect(report.extensions.map(\.element.name) == ["itunes:title", "link"])
            #expect(report.extensions.map(\.parent) == ["channel", "channel"])
            #expect(report.extensions.map { $0.namespace?.uri.map(String.init(describing:)) } == [podcast, atom])
            let item = try #require(report.items.first)
            #expect(item.extensions.map(\.element.textContent) == ["10:00", ""])
            #expect(item.extensions.map { $0.namespace?.uri.map(String.init(describing:)) } == [podcast, nil])
        }

        @Test func `an undeclared prefix is refused unless namespaces are unchecked`() {
            #expect(throws: W3C.XML.Parse.Error.self) { try channel("<undeclared:x/>") }
        }

        @Test func `the xml prefix is known without a declaration`() throws {
            let (_, report) = try channel("<xml:note/>")
            #expect(report.extensions.map(\.namespace) == [.xml])
        }

        @Test func `a feed whose own default namespace is declared on the root is read as RSS`() throws {
            let (channel, report) = try channel("<item><title>I</title></item>", root: #"xmlns="http://backend.userland.com/rss2""#)
            #expect(channel.items.count == 1)
            #expect(report.extensions.isEmpty)
        }

        @Test func `space around an address, a date and a permalink is no part of it`() throws {
            let (channel, report) = try channel(
                "<pubDate>\n Thu, 05 Nov 2026 00:00:00 GMT\n</pubDate><item><title>I</title><guid>\n \(Self.link)\t</guid></item>"
            )
            #expect(channel.published == (try IETF.RFC.`5322`.DateTime(year: 2026, month: 11, day: 5)))
            #expect(channel.items.first?.guid?.value == Self.link)
            #expect(report.omissions.isEmpty)
        }

        static let sample = """
            <?xml version="1.0"?>
            <rss version="2.0">
               <channel>
                  <title>Liftoff News</title>
                  <link>http://liftoff.msfc.nasa.gov/</link>
                  <description>Liftoff to Space Exploration.</description>
                  <language>en-us</language>
                  <pubDate>Tue, 10 Jun 2003 04:00:00 GMT</pubDate>
                  <lastBuildDate>Tue, 10 Jun 2003 09:41:01 GMT</lastBuildDate>
                  <docs>http://blogs.law.harvard.edu/tech/rss</docs>
                  <generator>Weblog Editor 2.0</generator>
                  <managingEditor>editor@example.com</managingEditor>
                  <webMaster>webmaster@example.com</webMaster>
                  <item>
                     <title>Star City</title>
                     <link>http://liftoff.msfc.nasa.gov/news/2003/news-starcity.asp</link>
                     <description>How do Americans get ready to work with Russians aboard the International Space Station? They take a crash course in culture, language and protocol at Russia's &lt;a href="http://howe.iki.rssi.ru/GCTC/gctc_e.htm"&gt;Star City&lt;/a&gt;.</description>
                     <pubDate>Tue, 03 Jun 2003 09:39:21 GMT</pubDate>
                     <guid>http://liftoff.msfc.nasa.gov/2003/06/03.html#item573</guid>
                  </item>
                  <item>
                     <description>Sky watchers in Europe, Asia, and parts of Alaska and Canada will experience a &lt;a href="http://science.nasa.gov/headlines/y2003/30may_solareclipse.htm"&gt;partial eclipse of the Sun&lt;/a&gt; on Saturday, May 31st.</description>
                     <pubDate>Fri, 30 May 2003 11:06:42 GMT</pubDate>
                     <guid>http://liftoff.msfc.nasa.gov/2003/05/30.html#item572</guid>
                  </item>
                  <item>
                     <title>The Engine That Does More</title>
                     <link>http://liftoff.msfc.nasa.gov/news/2003/news-VASIMR.asp</link>
                     <description>Before man travels to Mars, NASA hopes to design new engines that will let us fly through the Solar System more quickly.  The proposed VASIMR engine would do that.</description>
                     <pubDate>Tue, 27 May 2003 08:37:32 GMT</pubDate>
                     <guid>http://liftoff.msfc.nasa.gov/2003/05/27.html#item571</guid>
                  </item>
                  <item>
                     <title>Astronauts' Dirty Laundry</title>
                     <link>http://liftoff.msfc.nasa.gov/news/2003/news-laundry.asp</link>
                     <description>Compared to earlier spacecraft, the International Space Station has many luxuries, but laundry facilities are not one of them.  Instead, astronauts have other options.</description>
                     <pubDate>Tue, 20 May 2003 08:56:02 GMT</pubDate>
                     <guid>http://liftoff.msfc.nasa.gov/2003/05/20.html#item570</guid>
                  </item>
               </channel>
            </rss>
            """
    }
#endif
