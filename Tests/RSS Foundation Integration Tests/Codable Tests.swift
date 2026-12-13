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
                skipHours: [12],
                skipDays: [.monday],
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
        func `decoding an hour outside the day fails`() throws {
            #expect(throws: (any Swift::Error).self) {
                try JSONDecoder().decode(RSS.Hour.self, from: Data("24".utf8))
            }
        }
    }
}
