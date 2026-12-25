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
        func `W3C.XML.Document.init(_: RSS.Channel)`() throws {
            let channel = try Self.feed()
            Self.record("W3C.XML.Document.init(_: RSS.Channel)", expected: 20) {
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

        static func read<Value>(
            _ call: String,
            expected: UInt,
            _ element: W3C.XML.Element,
            _ read: (W3C.XML.Element, inout RSS.Parse.Report) throws(RSS.Parse.Error) -> Value
        ) {
            record(call, expected: expected) {
                var report = RSS.Parse.Report()
                do throws(RSS.Parse.Error) { Benchmark.consume(try read(element, &report)) } catch {}
            }
        }

        @Test
        func `RSS.Document.init(_:report:)`() throws {
            let document = W3C.XML.Document(try Self.feed())
            Self.record("RSS.Document.init(_:report:)", expected: 28) {
                var report = RSS.Parse.Report()
                do throws(RSS.Parse.Error) { Benchmark.consume(try RSS.Document(document, report: &report)) } catch {}
            }
        }

        @Test
        func `W3C.XML.Document.init(_: RSS.Document)`() throws {
            let document = RSS.Document(channel: try Self.feed())
            Self.record("W3C.XML.Document.init(_: RSS.Document)", expected: 20) { Benchmark.consume(W3C.XML.Document(document)) }
        }

        @Test
        func `RSS.Channel.init(_:report:)`() throws {
            let element = W3C.XML.Element(try Self.feed())
            Self.read("RSS.Channel.init(_:report:)", expected: 24, element, RSS.Channel.init(_:report:))
        }

        @Test
        func `RSS.Item.init(_:report:)`() throws {
            let element = W3C.XML.Element(try #require(try Self.feed().items.first))
            Self.read("RSS.Item.init(_:report:)", expected: 12, element, RSS.Item.init(_:report:))
        }

        @Test
        func `RSS.Category.init(_:report:)`() throws {
            let element = W3C.XML.Element(RSS.Category(domain: "d", value: "C"))
            Self.read("RSS.Category.init(_:report:)", expected: 0, element, RSS.Category.init(_:report:))
        }

        @Test
        func `RSS.GUID.init(_:report:)`() throws {
            let element = W3C.XML.Element(RSS.GUID(uri: try IETF.RFC.`3986`.URI("https://a.example/")))
            Self.read("RSS.GUID.init(_:report:)", expected: 1, element, RSS.GUID.init(_:report:))
        }

        @Test
        func `RSS.Enclosure.init(_:report:)`() throws {
            let element = W3C.XML.Element(RSS.Enclosure(url: try IETF.RFC.`3986`.URI("https://a.example/"), length: Cardinal(UInt(1)), type: "audio/mpeg"))
            Self.read("RSS.Enclosure.init(_:report:)", expected: 1, element, RSS.Enclosure.init(_:report:))
        }

        @Test
        func `RSS.Source.init(_:report:)`() throws {
            let element = W3C.XML.Element(RSS.Source(url: try IETF.RFC.`3986`.URI("https://a.example/"), value: "S"))
            Self.read("RSS.Source.init(_:report:)", expected: 1, element, RSS.Source.init(_:report:))
        }

        @Test
        func `RSS.Image.init(_:report:)`() throws {
            let element = W3C.XML.Element(try RSS.Image(url: try IETF.RFC.`3986`.URI("https://a.example/"), title: "T", link: try IETF.RFC.`3986`.URI("https://a.example/")))
            Self.read("RSS.Image.init(_:report:)", expected: 7, element, RSS.Image.init(_:report:))
        }

        @Test
        func `RSS.Cloud.init(_:report:)`() throws {
            let element = W3C.XML.Element(
                RSS.Cloud(
                    domain: try IETF.RFC.`1123`.Domain("rpc.example.com"),
                    port: 80,
                    path: try IETF.RFC.`3986`.URI.Path("/RPC2"),
                    registerProcedure: "pingMe",
                    protocol: .xmlRpc
                )
            )
            Self.read("RSS.Cloud.init(_:report:)", expected: 2, element, RSS.Cloud.init(_:report:))
        }

        @Test
        func `RSS.Text.Input.init(_:report:)`() throws {
            let element = W3C.XML.Element(RSS.Text.Input(title: "T", description: "D", name: "q", link: try IETF.RFC.`3986`.URI("https://a.example/")))
            Self.read("RSS.Text.Input.init(_:report:)", expected: 8, element, RSS.Text.Input.init(_:report:))
        }

        @Test
        func `RSS.Document.init(version:channel:)`() throws {
            let channel = try Self.feed()
            Self.record("RSS.Document.init(version:channel:)", expected: 0) { Benchmark.consume(RSS.Document(channel: channel)) }
        }

        @Test
        func `RSS.Parse.Omission.init(_:in:reason:)`() {
            let element = W3C.XML.Element(name: "rating")
            let parent = W3C.XML.Name("channel")
            Self.record("RSS.Parse.Omission.init(_:in:reason:)", expected: 0) {
                Benchmark.consume(RSS.Parse.Omission(element, in: parent, reason: .unknown))
            }
        }

        @Test
        func `RSS.Parse.Extension.init(_:in:)`() {
            let element = W3C.XML.Element(name: "itunes:author")
            let parent = W3C.XML.Name("channel")
            Self.record("RSS.Parse.Extension.init(_:in:)", expected: 0) { Benchmark.consume(RSS.Parse.Extension(element, in: parent)) }
        }

        @Test
        func `RSS.Parse.Extension.namespace`() {
            let element = W3C.XML.Element(name: "xml:note")
            let part = RSS.Parse.Extension(element, in: "channel")
            Self.record("RSS.Parse.Extension.namespace", expected: 0) { Benchmark.consume(part.namespace) }
        }
    }
#endif
