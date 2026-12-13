#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Rssboard_RSS
    import Testing

    extension Allocations {
        @Test
        func `GUID validated as a permalink`() {
            Self.record("RSSBoard.RSS.GUID.init(_:isPermaLink:)", expected: 12) {
                do throws(RSSBoard.RSS.Error) { Benchmark.consume(try RSSBoard.RSS.GUID("https://a.example/1", isPermaLink: true)) } catch {}
            }
        }
    }
#endif
