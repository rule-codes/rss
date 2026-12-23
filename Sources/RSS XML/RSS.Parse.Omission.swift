#if W3CXML
    public import RSS
    public import W3C_XML

    extension RSS.Parse {

        public struct Omission: Hashable, Sendable {

            public let element: W3C.XML.Element

            public let parent: W3C.XML.Name

            public let reason: Reason

            public init(_ element: W3C.XML.Element, in parent: W3C.XML.Name, reason: Reason) {
                self.element = element
                self.parent = parent
                self.reason = reason
            }
        }
    }
#endif
