#if W3CXML
    public import RSS
    public import W3C_XML

    extension RSS.Parse {

        public enum Error: Swift::Error, Hashable {

            case unexpected(W3C.XML.Name, expected: W3C.XML.Name)

            case missing(W3C.XML.Name, in: W3C.XML.Name)

            case unreadable(W3C.XML.Name, text: String)

            case attribute(W3C.XML.Name, of: W3C.XML.Name, value: String?)

            case refused(W3C.XML.Name, RSS.Error)
        }
    }
#endif
