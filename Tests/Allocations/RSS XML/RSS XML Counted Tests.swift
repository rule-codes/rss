#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import IETF_RFC_1123
    import IETF_RFC_3986
    import RSS
    import RSS_XML
    import Testing
    import W3C_XML

    extension Allocations {
        static func feed() throws -> RSS.Channel {
            let uri = try IETF.RFC.`3986`.URI("https://a.example/1")
            return RSS.Channel(
                title: "T",
                link: uri,
                description: "D",
                items: [try RSS.Item(title: "I", link: uri, guid: RSS.GUID(uri: uri))]
            )
        }

        @Test
        func `W3C.XML.Document.init(_:)`() throws {
            let channel = try Self.feed()
            Self.record("W3C.XML.Document.init(_:)", expected: 20) {
                Benchmark.consume(W3C.XML.Document(channel))
            }
        }

        @Test
        func `W3C.XML.Element.init(_: RSS.Channel)`() throws {
            let channel = try Self.feed()
            Self.record("W3C.XML.Element.init(_: RSS.Channel)", expected: 18) { Benchmark.consume(W3C.XML.Element(channel)) }
        }

        @Test
        func `W3C.XML.Element.init(_: RSS.Item)`() throws {
            let item = try #require(try Self.feed().items.first)
            Self.record("W3C.XML.Element.init(_: RSS.Item)", expected: 10) { Benchmark.consume(W3C.XML.Element(item)) }
        }

        @Test
        func `W3C.XML.Element.init(_: RSS.Category)`() {
            let category = RSS.Category(domain: "d", value: "C")
            Self.record("W3C.XML.Element.init(_: RSS.Category)", expected: 2) { Benchmark.consume(W3C.XML.Element(category)) }
        }

        @Test
        func `W3C.XML.Element.init(_: RSS.GUID)`() throws {
            let guid = RSS.GUID(uri: try IETF.RFC.`3986`.URI("https://a.example/1"))
            Self.record("W3C.XML.Element.init(_: RSS.GUID)", expected: 2) { Benchmark.consume(W3C.XML.Element(guid)) }
        }

        @Test
        func `W3C.XML.Element.init(_: RSS.Enclosure)`() throws {
            let enclosure = RSS.Enclosure(
                url: try IETF.RFC.`3986`.URI("https://a.example/a.mp3"),
                length: Cardinal(UInt(1)),
                type: "audio/mpeg"
            )
            Self.record("W3C.XML.Element.init(_: RSS.Enclosure)", expected: 1) { Benchmark.consume(W3C.XML.Element(enclosure)) }
        }

        @Test
        func `W3C.XML.Element.init(_: RSS.Source)`() throws {
            let source = RSS.Source(url: try IETF.RFC.`3986`.URI("https://a.example/"), value: "S")
            Self.record("W3C.XML.Element.init(_: RSS.Source)", expected: 2) { Benchmark.consume(W3C.XML.Element(source)) }
        }

        @Test
        func `W3C.XML.Element.init(_: RSS.Image)`() throws {
            let uri = try IETF.RFC.`3986`.URI("https://a.example/")
            let image = try RSS.Image(url: uri, title: "T", link: uri)
            Self.record("W3C.XML.Element.init(_: RSS.Image)", expected: 6) { Benchmark.consume(W3C.XML.Element(image)) }
        }

        @Test
        func `W3C.XML.Element.init(_: RSS.Cloud)`() throws {
            let cloud = RSS.Cloud(
                domain: try IETF.RFC.`1123`.Domain("rpc.example.com"),
                port: 80,
                path: try IETF.RFC.`3986`.URI.Path("/RPC2"),
                registerProcedure: "pingMe",
                protocol: .xmlRpc
            )
            Self.record("W3C.XML.Element.init(_: RSS.Cloud)", expected: 1) { Benchmark.consume(W3C.XML.Element(cloud)) }
        }

        @Test
        func `W3C.XML.Element.init(_: RSS.Text.Input)`() throws {
            let input = RSS.Text.Input(
                title: "T",
                description: "D",
                name: "q",
                link: try IETF.RFC.`3986`.URI("https://a.example/")
            )
            Self.record("W3C.XML.Element.init(_: RSS.Text.Input)", expected: 5) { Benchmark.consume(W3C.XML.Element(input)) }
        }
    }
#endif
