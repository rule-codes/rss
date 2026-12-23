#if W3CXML
    public import RSS

    extension RSS.Parse.Omission {

        public enum Reason: Hashable, Sendable {

            case unknown

            case repeated

            case error(RSS.Parse.Error)
        }
    }
#endif
