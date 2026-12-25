#if W3CXML
    public import RSS
    public import W3C_XML

    extension RSS.Channel {

        private static let once: Set<String> = [
            "title", "link", "description", "language", "copyright", "managingEditor", "webMaster", "pubDate", "lastBuildDate",
            "generator", "docs", "cloud", "ttl", "image", "textInput", "skipHours", "skipDays",
        ]

        private static let many: Set<String> = ["category", "item"]

        public init(_ element: W3C.XML.Element, report: inout RSS.Parse.Report) throws(RSS.Parse.Error) {
            var part = try RSS.Parse.Part(element, "channel", once: Self.once, many: Self.many)
            var items: [RSS.Parse.Report] = []
            self.init(
                title: try part.required("title", RSS.Parse.text),
                link: try part.required("link", RSS.Parse.uri),
                description: try part.required("description", RSS.Parse.text),
                language: part.optional("language", RSS.Parse.language),
                copyright: part.optional("copyright", RSS.Parse.text),
                managingEditor: part.optional("managingEditor", RSS.Parse.text),
                technicalContact: part.optional("webMaster", RSS.Parse.text),
                published: part.optional("pubDate", RSS.Parse.date),
                built: part.optional("lastBuildDate", RSS.Parse.date),
                categories: part.all("category", RSS.Category.init(_:report:)),
                generator: part.optional("generator", RSS.Parse.text),
                docs: part.optional("docs", RSS.Parse.uri),
                cloud: part.optional("cloud", RSS.Cloud.init(_:report:)),
                ttl: part.optional("ttl", RSS.Parse.count),
                image: part.optional("image", RSS.Image.init(_:report:)),
                textInput: part.optional("textInput", RSS.Text.Input.init(_:report:)),
                skip: Skip(
                    read: part.optional("skipHours", RSS.Parse.hours),
                    part.optional("skipDays", RSS.Parse.days)
                ),
                items: part.all("item") { element, _ throws(RSS.Parse.Error) in
                    var inner = RSS.Parse.Report()
                    let item = try RSS.Item(element, report: &inner)
                    items.append(inner)
                    return item
                }
            )
            part.report.items = items
            report.append(part.report)
        }
    }

    extension RSS.Channel.Skip {

        init?(read hours: Set<RSS.Hour>?, _ days: [RSS.Weekday]?) {
            guard hours != nil || days != nil else { return nil }
            self.init(hours: hours, days: days)
        }
    }
#endif
