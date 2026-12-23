#if W3CXML
    import IETF_RFC_1123
    import IETF_RFC_3986
    public import RSS
    public import W3C_XML

    extension RSS.Cloud {

        public init(_ element: W3C.XML.Element, report: inout RSS.Parse.Report) throws(RSS.Parse.Error) {
            let part = try RSS.Parse.Part(element, "cloud")
            self.init(
                domain: try part.attribute("domain") { (text: String) throws(IETF.RFC.`1123`.Domain.Error) in
                    try IETF.RFC.`1123`.Domain(text)
                },
                port: try part.attribute("port") { UInt16($0).map { IETF.RFC.`3986`.URI.Port($0) } },
                path: try part.attribute("path") { (text: String) throws(IETF.RFC.`3986`.URI.Path.Error) in
                    try IETF.RFC.`3986`.URI.Path(text)
                },
                registerProcedure: try part.attribute("registerProcedure"),
                protocol: Protocol(rawValue: try part.attribute("protocol"))
            )
            report.append(part.report)
        }
    }
#endif
