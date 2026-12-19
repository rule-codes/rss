#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import IETF_RFC_3986
    import RSS
    import Testing

    extension Allocations {
        static func address() throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://a.example/1")
        }

        @Test
        func `GUID validated as a permalink`() {
            Self.record("RSS.GUID.init(_:isPermaLink:)", expected: 12) {
                do throws(RSS.Error) { Benchmark.consume(try RSS.GUID("https://a.example/1", isPermaLink: true)) } catch {}
            }
        }

        @Test
        func `RSS.GUID.init(uri:)`() throws {
            let uri = try Self.address()
            Self.record("RSS.GUID.init(uri:)", expected: 0) {
                Benchmark.consume(RSS.GUID(uri: uri))
            }
        }

        @Test
        func `RSS.Image.init(url:title:link:width:height:description:)`() throws {
            let uri = try Self.address()
            Self.record("RSS.Image.init(url:title:link:width:height:description:)", expected: 0) {
                do throws(RSS.Error) {
                    Benchmark.consume(
                        try RSS.Image(url: uri, title: "T", link: uri, width: Cardinal(UInt(88)), height: Cardinal(UInt(31)))
                    )
                } catch {}
            }
        }

        @Test
        func `RSS.Source.init(url:value:)`() throws {
            let uri = try Self.address()
            Self.record("RSS.Source.init(url:value:)", expected: 0) {
                Benchmark.consume(RSS.Source(url: uri, value: "S"))
            }
        }

        @Test
        func `RSS.Text.Input.init(title:description:name:link:)`() throws {
            let uri = try Self.address()
            Self.record("RSS.Text.Input.init(title:description:name:link:)", expected: 0) {
                Benchmark.consume(RSS.Text.Input(title: "T", description: "D", name: "q", link: uri))
            }
        }

        @Test
        func `RSS.Enclosure.init(url:length:type:)`() throws {
            let uri = try Self.address()
            Self.record("RSS.Enclosure.init(url:length:type:)", expected: 0) {
                Benchmark.consume(RSS.Enclosure(url: uri, length: Cardinal(UInt(1)), type: "audio/mpeg"))
            }
        }

        @Test
        func `RSS.Hour.init(_:)`() {
            let value = 12
            Self.record("RSS.Hour.init(_:)", expected: 0) {
                Benchmark.consume(RSS.Hour(value))
            }
        }

        @Test
        func `RSS.Cloud.Protocol.init(rawValue:)`() {
            let value = "xml-rpc"
            Self.record("RSS.Cloud.`Protocol`.init(rawValue:)", expected: 0) {
                let made: RSS.Cloud.`Protocol` = .init(rawValue: value)
                Benchmark.consume(made)
            }
        }

        @Test
        func `RSS.Cloud.Protocol.init(stringLiteral:)`() {
            Self.record("RSS.Cloud.`Protocol`.init(stringLiteral:)", expected: 0) {
                let made: RSS.Cloud.`Protocol` = .init(stringLiteral: "xml-rpc")
                Benchmark.consume(made)
            }
        }

        @Test
        func `RSS.Cloud.Protocol.description`() {
            let value: RSS.Cloud.`Protocol` = .soap11
            Self.record("RSS.Cloud.`Protocol`.description", expected: 0) {
                Benchmark.consume(value.description)
            }
        }
    }
#endif
