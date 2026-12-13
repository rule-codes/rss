#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import RSS
    import Testing

    extension Allocations {
        @Test
        func `GUID validated as a permalink`() {
            Self.record("RSS.GUID.init(_:isPermaLink:)", expected: 12) {
                do throws(RSS.Error) { Benchmark.consume(try RSS.GUID("https://a.example/1", isPermaLink: true)) } catch {}
            }
        }
    }
#endif
