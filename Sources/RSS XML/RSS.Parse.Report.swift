#if W3CXML
    public import RSS

    extension RSS.Parse {

        public struct Report: Hashable, Sendable {

            public internal(set) var omissions: [Omission]

            public internal(set) var extensions: [Extension]

            public internal(set) var items: [Report]

            public init(omissions: [Omission] = [], extensions: [Extension] = [], items: [Report] = []) {
                self.omissions = omissions
                self.extensions = extensions
                self.items = items
            }
        }
    }

    extension RSS.Parse.Report {

        mutating func append(_ other: Self) {
            omissions += other.omissions
            extensions += other.extensions
            items += other.items
        }
    }
#endif
