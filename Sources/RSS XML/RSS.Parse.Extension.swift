#if W3CXML
    public import RSS
    public import W3C_XML

    extension RSS.Parse {

        public struct Extension: Hashable, Sendable {

            public let element: W3C.XML.Element

            public let parent: W3C.XML.Name

            public init(_ element: W3C.XML.Element, in parent: W3C.XML.Name) {
                self.element = element
                self.parent = parent
            }
        }
    }

    extension RSS.Parse.Extension {

        public var namespace: W3C.XML.Namespace? {
            element.namespaces.last { $0.prefix == element.name.prefix } ?? (element.name.prefix == "xml" ? .xml : nil)
        }
    }
#endif
