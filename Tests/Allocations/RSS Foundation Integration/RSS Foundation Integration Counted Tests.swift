#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import Foundation
    import IETF_RFC_1123
    import IETF_RFC_3986
    import RSS
    import RSS_Foundation_Integration
    import Testing

    extension Allocations {
        static func coding<Value: Encodable>(_ value: Value) throws -> (Data, JSONDecoder, JSONEncoder) {
            (try JSONEncoder().encode(value), JSONDecoder(), JSONEncoder())
        }

        static func uri() throws -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://a.example/1")
        }

        static func cloud() throws -> RSS.Cloud {
            RSS.Cloud(
                domain: try IETF.RFC.`1123`.Domain("rpc.example.com"),
                port: 80,
                path: try IETF.RFC.`3986`.URI.Path("/RPC2"),
                registerProcedure: "pingMe",
                protocol: .xmlRpc
            )
        }

        @Test
        func `RSS.Category coded`() throws {
            let value = RSS.Category(domain: "d", value: "C")
            let (data, decoder, encoder) = try Self.coding(value)
            Self.record("RSS.Category.init(from:)", expected: 11) {
                do { Benchmark.consume(try decoder.decode(RSS.Category.self, from: data)) } catch {}
            }
            Self.record("RSS.Category.encode(to:)", expected: 8) {
                do { Benchmark.consume(try encoder.encode(value)) } catch {}
            }
        }

        @Test
        func `RSS.Channel coded`() throws {
            let channel = RSS.Channel(
                title: "T",
                link: try Self.uri(),
                description: "D",
                items: [try RSS.Item(title: "I", link: try Self.uri())]
            )
            let value = channel
            let (data, decoder, encoder) = try Self.coding(value)
            Self.record("RSS.Channel.init(from:)", expected: 53) {
                do { Benchmark.consume(try decoder.decode(RSS.Channel.self, from: data)) } catch {}
            }
            Self.record("RSS.Channel.encode(to:)", expected: 25) {
                do { Benchmark.consume(try encoder.encode(value)) } catch {}
            }
        }

        @Test
        func `RSS.Cloud coded`() throws {
            let value = try Self.cloud()
            let (data, decoder, encoder) = try Self.coding(value)
            Self.record("RSS.Cloud.init(from:)", expected: 31) {
                do { Benchmark.consume(try decoder.decode(RSS.Cloud.self, from: data)) } catch {}
            }
            Self.record("RSS.Cloud.encode(to:)", expected: 10) {
                do { Benchmark.consume(try encoder.encode(value)) } catch {}
            }
        }

        @Test
        func `RSS.Cloud.Protocol coded`() throws {
            typealias Kind = RSS.Cloud.`Protocol`
            let protocolValue: Kind = .xmlRpc
            let value = protocolValue
            let (data, decoder, encoder) = try Self.coding(value)
            Self.record("RSS.Cloud.`Protocol`.init(from:)", expected: 5) {
                do { Benchmark.consume(try decoder.decode(Kind.self, from: data)) } catch {}
            }
            Self.record("RSS.Cloud.`Protocol`.encode(to:)", expected: 3) {
                do { Benchmark.consume(try encoder.encode(value)) } catch {}
            }
        }

        @Test
        func `RSS.Enclosure coded`() throws {
            let value = RSS.Enclosure(url: try Self.uri(), length: Cardinal(UInt(1)), type: "audio/mpeg")
            let (data, decoder, encoder) = try Self.coding(value)
            Self.record("RSS.Enclosure.init(from:)", expected: 26) {
                do { Benchmark.consume(try decoder.decode(RSS.Enclosure.self, from: data)) } catch {}
            }
            Self.record("RSS.Enclosure.encode(to:)", expected: 10) {
                do { Benchmark.consume(try encoder.encode(value)) } catch {}
            }
        }

        @Test
        func `RSS.GUID coded`() throws {
            let value = RSS.GUID(uri: try Self.uri())
            let (data, decoder, encoder) = try Self.coding(value)
            Self.record("RSS.GUID.init(from:)", expected: 23) {
                do { Benchmark.consume(try decoder.decode(RSS.GUID.self, from: data)) } catch {}
            }
            Self.record("RSS.GUID.encode(to:)", expected: 8) {
                do { Benchmark.consume(try encoder.encode(value)) } catch {}
            }
        }

        @Test
        func `RSS.Hour coded`() throws {
            let value = RSS.Hour(integerLiteral: 12)
            let (data, decoder, encoder) = try Self.coding(value)
            Self.record("RSS.Hour.init(from:)", expected: 6) {
                do { Benchmark.consume(try decoder.decode(RSS.Hour.self, from: data)) } catch {}
            }
            Self.record("RSS.Hour.encode(to:)", expected: 3) {
                do { Benchmark.consume(try encoder.encode(value)) } catch {}
            }
        }

        @Test
        func `RSS.Image coded`() throws {
            let value = try RSS.Image(url: try Self.uri(), title: "T", link: try Self.uri())
            let (data, decoder, encoder) = try Self.coding(value)
            Self.record("RSS.Image.init(from:)", expected: 40) {
                do { Benchmark.consume(try decoder.decode(RSS.Image.self, from: data)) } catch {}
            }
            Self.record("RSS.Image.encode(to:)", expected: 10) {
                do { Benchmark.consume(try encoder.encode(value)) } catch {}
            }
        }

        @Test
        func `RSS.Item coded`() throws {
            let value = try RSS.Item(title: "I", link: try Self.uri())
            let (data, decoder, encoder) = try Self.coding(value)
            Self.record("RSS.Item.init(from:)", expected: 28) {
                do { Benchmark.consume(try decoder.decode(RSS.Item.self, from: data)) } catch {}
            }
            Self.record("RSS.Item.encode(to:)", expected: 11) {
                do { Benchmark.consume(try encoder.encode(value)) } catch {}
            }
        }

        @Test
        func `RSS.Source coded`() throws {
            let value = RSS.Source(url: try Self.uri(), value: "S")
            let (data, decoder, encoder) = try Self.coding(value)
            Self.record("RSS.Source.init(from:)", expected: 26) {
                do { Benchmark.consume(try decoder.decode(RSS.Source.self, from: data)) } catch {}
            }
            Self.record("RSS.Source.encode(to:)", expected: 10) {
                do { Benchmark.consume(try encoder.encode(value)) } catch {}
            }
        }

        @Test
        func `RSS.Text.Input coded`() throws {
            let value = RSS.Text.Input(title: "T", description: "D", name: "q", link: try Self.uri())
            let (data, decoder, encoder) = try Self.coding(value)
            Self.record("RSS.Text.Input.init(from:)", expected: 26) {
                do { Benchmark.consume(try decoder.decode(RSS.Text.Input.self, from: data)) } catch {}
            }
            Self.record("RSS.Text.Input.encode(to:)", expected: 10) {
                do { Benchmark.consume(try encoder.encode(value)) } catch {}
            }
        }

        @Test
        func `RSS.Weekday coded`() throws {
            let value = RSS.Weekday.monday
            let (data, decoder, encoder) = try Self.coding(value)
            Self.record("RSS.Weekday.init(from:)", expected: 5) {
                do { Benchmark.consume(try decoder.decode(RSS.Weekday.self, from: data)) } catch {}
            }
            Self.record("RSS.Weekday.encode(to:)", expected: 3) {
                do { Benchmark.consume(try encoder.encode(value)) } catch {}
            }
        }
    }
#endif
