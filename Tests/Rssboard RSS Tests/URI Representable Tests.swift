import IETF_RFC_3986
import Rssboard_RSS
import Testing

enum `URI Representable Tests` {}

extension `URI Representable Tests` {
    @Suite
    struct `URI representable links` {

        @Test
        func `a channel link takes a URI`() throws {
            let channel = RSSBoard.RSS.Channel(
                title: "Test",
                link: try IETF.RFC.`3986`.URI("https://example.com"),
                description: "Test channel"
            )

            #expect(channel.link.value == "https://example.com")
        }

        @Test
        func `an item link takes a URI`() throws {
            let item = try RSSBoard.RSS.Item(
                title: "Test Item",
                link: try IETF.RFC.`3986`.URI("https://example.com/item")
            )

            #expect(item.link?.value == "https://example.com/item")
        }

        @Test
        func `an enclosure url takes a URI`() throws {
            let enclosure = RSSBoard.RSS.Enclosure(
                url: try IETF.RFC.`3986`.URI("https://example.com/media.mp3"),
                length: 1024,
                type: "audio/mpeg"
            )

            #expect(enclosure.url.value == "https://example.com/media.mp3")
        }
    }
}
