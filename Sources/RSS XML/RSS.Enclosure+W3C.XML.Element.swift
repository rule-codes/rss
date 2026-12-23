#if W3CXML
    public import RSS
    public import W3C_XML

    extension RSS.Enclosure {

        public init(_ element: W3C.XML.Element, report: inout RSS.Parse.Report) throws(RSS.Parse.Error) {
            let part = try RSS.Parse.Part(element, "enclosure")
            self.init(
                url: try part.attribute("url", RSS.Parse.uri),
                length: try part.attribute("length", RSS.Parse.count),
                type: try part.attribute("type")
            )
            report.append(part.report)
        }
    }
#endif
