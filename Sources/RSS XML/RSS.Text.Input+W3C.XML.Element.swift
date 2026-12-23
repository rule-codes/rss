#if W3CXML
    public import RSS
    public import W3C_XML

    extension RSS.Text.Input {

        public init(_ element: W3C.XML.Element, report: inout RSS.Parse.Report) throws(RSS.Parse.Error) {
            var part = try RSS.Parse.Part(element, "textInput", once: ["title", "description", "name", "link"])
            self.init(
                title: try part.required("title", RSS.Parse.text),
                description: try part.required("description", RSS.Parse.text),
                name: try part.required("name", RSS.Parse.text),
                link: try part.required("link", RSS.Parse.uri)
            )
            report.append(part.report)
        }
    }
#endif
