import IETF_RFC_3986
import IETF_RFC_5322
import IETF_RFC_5646
import Rssboard_RSS
import Testing

enum `Channel Tests` {}

extension `Channel Tests` {
    @Suite
    struct `RSS channels` {

        @Test
        func `a channel needs a title, a link and a description`() throws {
            let channel = RSSBoard.RSS.Channel(
                title: "Test Feed",
                link: try IETF.RFC.`3986`.URI("https://example.com"),
                description: "A test feed"
            )

            #expect(channel.title == "Test Feed")
            #expect(channel.link.value == "https://example.com")
            #expect(channel.description == "A test feed")
            #expect(channel.items.isEmpty)
        }

        @Test
        func `a channel records publication metadata`() throws {
            let pubDate = try IETF.RFC.`5322`.DateTime(
                year: 2025,
                month: 1,
                day: 1,
                hour: 12,
                minute: 0,
                second: 0
            )
            let channel = RSSBoard.RSS.Channel(
                title: "Test Feed",
                link: try IETF.RFC.`3986`.URI("https://example.com"),
                description: "A test feed",
                language: try IETF.RFC.`5646`.Tag("en-US"),
                copyright: "© 2025",
                managingEditor: "editor@example.com",
                technicalContact: "webmaster@example.com",
                pubDate: pubDate,
                generator: "My Generator"
            )

            #expect(channel.language?.value == "en-US")
            #expect(channel.copyright == "© 2025")
            #expect(channel.managingEditor == "editor@example.com")
            #expect(channel.technicalContact == "webmaster@example.com")
            #expect(channel.pubDate == pubDate)
            #expect(channel.generator == "My Generator")
        }

        @Test
        func `a channel carries its items`() throws {
            let channel = RSSBoard.RSS.Channel(
                title: "Test Feed",
                link: try IETF.RFC.`3986`.URI("https://example.com"),
                description: "A test feed",
                items: [
                    try RSSBoard.RSS.Item(
                        title: "Test Item",
                        description: "Item description",
                        link: try IETF.RFC.`3986`.URI("https://example.com/item1")
                    )
                ]
            )

            #expect(channel.items.count == 1)
            #expect(channel.items[0].title == "Test Item")
            #expect(channel.items[0].description == "Item description")
        }

        @Test
        func `a channel category may name its domain`() throws {
            let channel = RSSBoard.RSS.Channel(
                title: "Test Feed",
                link: try IETF.RFC.`3986`.URI("https://example.com"),
                description: "A test feed",
                categories: [
                    RSSBoard.RSS.Category(domain: "https://example.com/categories", value: "Technology"),
                    "News",
                ]
            )

            #expect(channel.categories[0].domain == "https://example.com/categories")
            #expect(channel.categories[0].value == "Technology")
            #expect(channel.categories[1].domain == nil)
            #expect(channel.categories[1].value == "News")
        }

        @Test
        func `an item needs a title or a description`() throws {
            #expect(try RSSBoard.RSS.Item(title: "Test").description == nil)
            #expect(try RSSBoard.RSS.Item(description: "Test description").title == nil)

            #expect(throws: RSSBoard.RSS.Error.itemRequiresTitleOrDescription) {
                try RSSBoard.RSS.Item()
            }
        }

        @Test
        func `an image stays within the maximum width and height`() throws {
            let image = try RSSBoard.RSS.Image(
                url: try IETF.RFC.`3986`.URI("https://example.com/logo.png"),
                title: "Logo",
                link: try IETF.RFC.`3986`.URI("https://example.com"),
                width: 88,
                height: 31
            )

            #expect(image.width == 88)
            #expect(image.height == 31)

            #expect(throws: RSSBoard.RSS.Error.imageWidthExceedsMaximum(145)) {
                try RSSBoard.RSS.Image(
                    url: try IETF.RFC.`3986`.URI("https://example.com/logo.png"),
                    title: "Logo",
                    link: try IETF.RFC.`3986`.URI("https://example.com"),
                    width: 145
                )
            }

            #expect(throws: RSSBoard.RSS.Error.imageHeightExceedsMaximum(401)) {
                try RSSBoard.RSS.Image(
                    url: try IETF.RFC.`3986`.URI("https://example.com/logo.png"),
                    title: "Logo",
                    link: try IETF.RFC.`3986`.URI("https://example.com"),
                    height: 401
                )
            }
        }
    }
}
