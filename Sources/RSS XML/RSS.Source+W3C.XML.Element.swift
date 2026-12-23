#if W3CXML
    public import RSS
    public import W3C_XML

    extension RSS.Source {

        public init(_ element: W3C.XML.Element, report: inout RSS.Parse.Report) throws(RSS.Parse.Error) {
            let part = try RSS.Parse.Part(element, "source")
            self.init(url: try part.attribute("url", RSS.Parse.uri), value: element.textContent)
            report.append(part.report)
        }
    }
#endif
