#if W3CXML
    public import RSS
    public import W3C_XML

    extension RSS.Item {

        private static let once: Set<String> = [
            "title", "description", "link", "author", "comments", "enclosure", "guid", "pubDate", "source",
        ]

        private static let many: Set<String> = ["category"]

        public init(_ element: W3C.XML.Element, report: inout RSS.Parse.Report) throws(RSS.Parse.Error) {
            var part = try RSS.Parse.Part(element, "item", once: Self.once, many: Self.many)
            let title = part.optional("title", RSS.Parse.text)
            let description = part.optional("description", RSS.Parse.text)
            let link = part.optional("link", RSS.Parse.uri)
            let author = part.optional("author", RSS.Parse.text)
            let categories = part.all("category", RSS.Category.init(_:report:))
            let comments = part.optional("comments", RSS.Parse.uri)
            let enclosure = part.optional("enclosure", RSS.Enclosure.init(_:report:))
            let guid = part.optional("guid", RSS.GUID.init(_:report:))
            let published = part.optional("pubDate", RSS.Parse.date)
            let source = part.optional("source", RSS.Source.init(_:report:))
            self = try part.refusable { () throws(RSS.Error) in
                try RSS.Item(
                    title: title,
                    description: description,
                    link: link,
                    author: author,
                    categories: categories,
                    comments: comments,
                    enclosure: enclosure,
                    guid: guid,
                    pubDate: published,
                    source: source
                )
            }
            report.append(part.report)
        }
    }
#endif
