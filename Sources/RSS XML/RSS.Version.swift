#if W3CXML
    public import RSS

    extension RSS {

        public enum Version: String, Hashable, Sendable, CaseIterable {
            case v0_91 = "0.91"
            case v0_92 = "0.92"
            case v2_0 = "2.0"
        }
    }
#endif
