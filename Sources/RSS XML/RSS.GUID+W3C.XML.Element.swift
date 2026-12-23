#if W3CXML
    public import RSS
    public import W3C_XML

    extension RSS.GUID {

        public init(_ element: W3C.XML.Element, report: inout RSS.Parse.Report) throws(RSS.Parse.Error) {
            let part = try RSS.Parse.Part(element, "guid")
            let isPermaLink = element.attribute("isPermaLink") == nil ? true : try part.attribute("isPermaLink") { Bool($0) }
            let text = element.textContent
            self = try part.refusable { () throws(RSS.Error) in
                try RSS.GUID(isPermaLink ? RSS.Parse.trimmed(text) : text, isPermaLink: isPermaLink)
            }
            report.append(part.report)
        }
    }
#endif
