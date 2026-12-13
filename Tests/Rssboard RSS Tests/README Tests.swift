import IETF_RFC_3986
import IETF_RFC_5322
import IETF_RFC_5646
import Rssboard_RSS
import Testing

enum `README Tests` {}

extension `README Tests` {
    @Suite
    struct `README examples` {

        @Test
        func `Quick Start writes a blog feed`() throws {
            let channel = RSSBoard.RSS.Channel(
                title: "My Blog",
                link: try IETF.RFC.`3986`.URI("https://example.com"),
                description: "A blog about Swift development",
                language: try IETF.RFC.`5646`.Tag("en-US"),
                items: [
                    try RSSBoard.RSS.Item(
                        title: "First Post",
                        description: "Hello, world!",
                        link: try IETF.RFC.`3986`.URI("https://example.com/post1"),
                        pubDate: try IETF.RFC.`5322`.DateTime(year: 2025, month: 1, day: 1)
                    )
                ]
            )

            #expect(channel.title == "My Blog")
            #expect(channel.link.value == "https://example.com")
            #expect(channel.language?.value == "en-US")
            #expect(channel.items.count == 1)
            #expect(channel.items[0].title == "First Post")
        }

        @Test
        func `Usage Examples writes a podcast feed with an enclosure`() throws {
            let channel = RSSBoard.RSS.Channel(
                title: "Tech Podcast",
                link: try IETF.RFC.`3986`.URI("https://example.com/podcast"),
                description: "A podcast about technology",
                categories: [
                    RSSBoard.RSS.Category(domain: "https://example.com/cats", value: "Tech")
                ],
                items: [
                    try RSSBoard.RSS.Item(
                        title: "Episode 1: Getting Started",
                        description: "In this episode we discuss...",
                        link: try IETF.RFC.`3986`.URI("https://example.com/episode1"),
                        categories: ["Technology", "Programming"],
                        enclosure: RSSBoard.RSS.Enclosure(
                            url: try IETF.RFC.`3986`.URI("https://example.com/audio.mp3"),
                            length: 123456,
                            type: "audio/mpeg"
                        ),
                        guid: try RSSBoard.RSS.GUID("unique-id-123", isPermaLink: false),
                        pubDate: try IETF.RFC.`5322`.DateTime(year: 2025, month: 1, day: 1)
                    )
                ]
            )

            #expect(channel.categories.count == 1)
            #expect(channel.items[0].enclosure?.type == "audio/mpeg")
            #expect(channel.items[0].guid?.isPermaLink == false)
        }
    }
}
