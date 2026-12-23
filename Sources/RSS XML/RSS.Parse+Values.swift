#if W3CXML
    import Cardinal
    import IETF_RFC_3986
    import IETF_RFC_5322
    import IETF_RFC_5646
    import RSS
    import Standard_Library_Extensions
    import W3C_XML

    extension RSS.Parse {

        static func trimmed(_ text: String) -> String {
            String(Substring(text.utf8.trimming(where: { W3C.XML.isWhitespace(Byte(bitPattern: $0)) })))
        }

        static func value<Value, Failure: Swift::Error>(_ text: String, _ read: (String) throws(Failure) -> Value?) -> Value? {
            do throws(Failure) {
                return try read(trimmed(text))
            } catch {
                return nil
            }
        }

        static func value<Value, Failure: Swift::Error>(
            _ element: W3C.XML.Element,
            _ report: inout Report,
            _ read: (String) throws(Failure) -> Value?
        ) throws(RSS.Parse.Error) -> Value {
            let text = try text(element, &report)
            guard let value = value(text, read) else { throw .unreadable(element.name, text: text) }
            return value
        }

        static func text(_ element: W3C.XML.Element, _ report: inout Report) throws(RSS.Parse.Error) -> String {
            report.append(try Part(element, element.name).report)
            return element.textContent
        }

        static func uri(_ text: String) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI? {
            try IETF.RFC.`3986`.URI(text)
        }

        static func uri(_ element: W3C.XML.Element, _ report: inout Report) throws(RSS.Parse.Error) -> IETF.RFC.`3986`.URI {
            try value(element, &report, uri)
        }

        static func date(_ element: W3C.XML.Element, _ report: inout Report) throws(RSS.Parse.Error) -> IETF.RFC.`5322`.DateTime {
            try value(element, &report) { (text: String) throws(IETF.RFC.`5322`.DateTime.Error) in try IETF.RFC.`5322`.DateTime(text) }
        }

        static func language(_ element: W3C.XML.Element, _ report: inout Report) throws(RSS.Parse.Error) -> IETF.RFC.`5646`.Tag {
            try value(element, &report) { (text: String) throws(IETF.RFC.`5646`.Error) in try IETF.RFC.`5646`.Tag(text) }
        }

        static func count(_ text: String) -> Cardinal? {
            UInt(text).map { Cardinal($0) }
        }

        static func count(_ element: W3C.XML.Element, _ report: inout Report) throws(RSS.Parse.Error) -> Cardinal {
            try value(element, &report, count)
        }

        static func hours(_ element: W3C.XML.Element, _ report: inout Report) throws(RSS.Parse.Error) -> Set<RSS.Hour> {
            var part = try Part(element, element.name, many: ["hour"])
            let hours = part.all("hour") { element, report throws(RSS.Parse.Error) in
                try value(element, &report) { UInt8($0).flatMap { RSS.Hour($0) } }
            }
            report.append(part.report)
            return Set(hours)
        }

        static func days(_ element: W3C.XML.Element, _ report: inout Report) throws(RSS.Parse.Error) -> [RSS.Weekday] {
            var part = try Part(element, element.name, many: ["day"])
            let days = part.all("day") { element, report throws(RSS.Parse.Error) in
                try value(element, &report) { RSS.Weekday(rawValue: $0) }
            }
            report.append(part.report)
            return days
        }
    }
#endif
