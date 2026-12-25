#if W3CXML
    public import RSS
    public import W3C_XML

    extension RSS.Image {

        private static let once: Set<String> = ["url", "title", "link", "width", "height", "description"]

        public init(_ element: W3C.XML.Element, report: inout RSS.Parse.Report) throws(RSS.Parse.Error) {
            var part = try RSS.Parse.Part(element, "image", once: Self.once)
            let url = try part.required("url", RSS.Parse.uri)
            let title = try part.required("title", RSS.Parse.text)
            let link = try part.required("link", RSS.Parse.uri)
            let width = part.optional("width", RSS.Parse.count)
            let height = part.optional("height", RSS.Parse.count)
            let description = part.optional("description", RSS.Parse.text)
            self = try part.refusable { () throws(RSS.Error) in
                try RSS.Image(url: url, title: title, link: link, width: width, height: height, description: description)
            }
            report.append(part.report)
        }
    }
#endif
