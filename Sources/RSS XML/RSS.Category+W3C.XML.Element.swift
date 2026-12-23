#if W3CXML
    public import RSS
    public import W3C_XML

    extension RSS.Category {

        public init(_ element: W3C.XML.Element, report: inout RSS.Parse.Report) throws(RSS.Parse.Error) {
            let part = try RSS.Parse.Part(element, "category")
            self.init(domain: element.attribute("domain").map { Taxonomy($0) }, value: element.textContent)
            report.append(part.report)
        }
    }
#endif
