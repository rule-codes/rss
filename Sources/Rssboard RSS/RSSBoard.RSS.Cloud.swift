public import IETF_RFC_1123
public import IETF_RFC_3986

extension RSSBoard.RSS {

    public struct Cloud: Hashable, Sendable {
        public let domain: IETF.RFC.`1123`.Domain
        public let port: IETF.RFC.`3986`.URI.Port
        public let path: IETF.RFC.`3986`.URI.Path
        public let registerProcedure: String
        public let `protocol`: `Protocol`

        @_disfavoredOverload
        public init(
            domain: IETF.RFC.`1123`.Domain,
            port: IETF.RFC.`3986`.URI.Port,
            path: IETF.RFC.`3986`.URI.Path,
            registerProcedure: String,
            protocol: `Protocol`
        ) {
            self.domain = domain
            self.port = port
            self.path = path
            self.registerProcedure = registerProcedure
            self.protocol = `protocol`
        }
    }
}
