import Foundation
import IETF_RFC_1123
import IETF_RFC_3986
import IETF_RFC_5322
import IETF_RFC_5646
import RSS
import RSS_Foundation_Integration
import Testing

enum `Codable Tests` {}

extension `Codable Tests` {
    @Suite
    struct `RSS through Foundation Codable` {
        @Test
        func `a channel survives a JSON round trip`() throws {
            let channel = RSS.Channel(
                title: "My Blog",
                link: try IETF.RFC.`3986`.URI("https://example.com"),
                description: "A blog about Swift development",
                language: try IETF.RFC.`5646`.Tag("en-US"),
                categories: ["Technology"],
                skip: .init(hours: [try #require(RSS.Hour(12))], days: [.monday]),
                items: [
                    try RSS.Item(
                        title: "First Post",
                        description: "Hello, world!",
                        link: try IETF.RFC.`3986`.URI("https://example.com/post1"),
                        guid: RSS.GUID("https://example.com/post1"),
                        pubDate: try IETF.RFC.`5322`.DateTime(year: 2025, month: 1, day: 1)
                    )
                ]
            )

            let decoded = try JSONDecoder().decode(
                RSS.Channel.self,
                from: try JSONEncoder().encode(channel)
            )

            #expect(decoded == channel)
        }

        @Test
        func `every optional field survives a JSON round trip`() throws {
            let link = try IETF.RFC.`3986`.URI("https://example.com")
            let date = try IETF.RFC.`5322`.DateTime(year: 2025, month: 1, day: 1)
            let channel = RSS.Channel(
                title: "My Blog",
                link: link,
                description: "A blog about Swift development",
                copyright: "© 2025",
                managingEditor: "editor@example.com",
                technicalContact: "webmaster@example.com",
                published: date,
                built: date,
                categories: [RSS.Category(domain: "https://example.com/categories", value: "Technology")],
                generator: "My Generator",
                docs: link,
                cloud: RSS.Cloud(
                    domain: try IETF.RFC.`1123`.Domain("rpc.example.com"),
                    port: 80,
                    path: try IETF.RFC.`3986`.URI.Path("/RPC2"),
                    registerProcedure: "pingMe",
                    protocol: .soap11
                ),
                ttl: 60,
                image: try RSS.Image(url: link, title: "Logo", link: link, width: 88, height: 31, description: "The logo"),
                textInput: RSS.Text.Input(title: "Search", description: "Search the feed", name: "q", link: link),
                items: [
                    try RSS.Item(
                        title: "First Post",
                        categories: ["Swift"],
                        comments: link,
                        enclosure: RSS.Enclosure(url: link, length: 1024, type: "audio/mpeg"),
                        source: RSS.Source(url: link, value: "Elsewhere")
                    )
                ]
            )

            let decoded = try JSONDecoder().decode(
                RSS.Channel.self,
                from: try JSONEncoder().encode(channel)
            )

            #expect(decoded == channel)
        }

        @Test
        func `missing categories and items decode as empty lists`() throws {
            let channel = try JSONDecoder().decode(
                RSS.Channel.self,
                from: Data(#"{"title":"T","link":"https://example.com","description":"D"}"#.utf8)
            )
            let item = try JSONDecoder().decode(RSS.Item.self, from: Data(#"{"title":"T"}"#.utf8))

            #expect(channel.categories.isEmpty)
            #expect(channel.items.isEmpty)
            #expect(item.categories.isEmpty)
        }

        @Test
        func `a GUID without isPermaLink decodes as a permalink`() throws {
            let guid = try JSONDecoder().decode(RSS.GUID.self, from: Data(#"{"value":"https://example.com/1"}"#.utf8))

            #expect(guid.isPermaLink)
        }

        @Test
        func `a cloud registration survives a JSON round trip`() throws {
            let cloud = RSS.Cloud(
                domain: try IETF.RFC.`1123`.Domain("rpc.example.com"),
                port: 80,
                path: try IETF.RFC.`3986`.URI.Path("/RPC2"),
                registerProcedure: "pingMe",
                protocol: .xmlRpc
            )

            let decoded = try JSONDecoder().decode(
                RSS.Cloud.self,
                from: try JSONEncoder().encode(cloud)
            )

            #expect(decoded == cloud)
        }

        @Test
        func `decoding a permalink GUID that is not a URI fails`() throws {
            let json = Data(#"{"value":"not a url","isPermaLink":true}"#.utf8)

            #expect(throws: RSS.Error.invalidPermalink("not a url")) {
                try JSONDecoder().decode(RSS.GUID.self, from: json)
            }
        }

        @Test
        func `an item's author and a GUID that is no permalink survive a JSON round trip`() throws {
            let item = try RSS.Item(title: "T", author: "author@example.com", guid: RSS.GUID("post 1", isPermaLink: false))
            #expect(try JSONDecoder().decode(RSS.Item.self, from: try JSONEncoder().encode(item)) == item)
        }

        @Test
        func `a language that is no language tag is left out`() throws {
            let channel = try JSONDecoder().decode(
                RSS.Channel.self,
                from: Data(#"{"title":"T","link":"https://example.com","description":"D","language":"?"}"#.utf8)
            )
            #expect(channel.language == nil)
            #expect(channel.title == "T")
        }

        @Test
        func `decoding a day that is no weekday fails`() throws {
            #expect(try JSONDecoder().decode(RSS.Weekday.self, from: Data(#""Monday""#.utf8)) == .monday)
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(RSS.Weekday.self, from: Data(#""Mon""#.utf8))
            }
        }

        @Test
        func `decoding an hour outside the day fails`() throws {
            #expect(throws: (any Swift::Error).self) {
                try JSONDecoder().decode(RSS.Hour.self, from: Data("24".utf8))
            }
        }
    }
}
