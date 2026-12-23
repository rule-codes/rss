#if W3CXML
    import W3C_XML

    extension W3C.XML.Element {

        var defaultNamespace: IETF.RFC.`3987`.IRI.Reference? {
            namespaces.last { $0.prefix == nil }?.uri
        }

        func inheriting(_ outer: [W3C.XML.Namespace]) -> Self {
            var element = self
            let declared = Set(namespaces.map(\.prefix))
            element.namespaces = declared.isEmpty ? outer : outer.filter { !declared.contains($0.prefix) } + namespaces
            return element
        }
    }
#endif
