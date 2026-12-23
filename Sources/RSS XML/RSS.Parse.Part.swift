#if W3CXML
    import RSS
    import W3C_XML

    extension RSS.Parse {

        struct Part {

            let element: W3C.XML.Element

            var children: [String: [W3C.XML.Element]]

            var report: Report

            init(
                _ element: W3C.XML.Element,
                _ name: W3C.XML.Name,
                once: Set<String> = [],
                many: Set<String> = []
            ) throws(RSS.Parse.Error) {
                guard element.name == name else { throw .unexpected(element.name, expected: name) }
                self.element = element
                self.children = [:]
                self.report = Report()

                let namespace = element.defaultNamespace
                for case .element(let written) in element.content {
                    let child = written.inheriting(element.namespaces)
                    guard child.name.prefix == nil, child.defaultNamespace == nil || child.defaultNamespace == namespace else {
                        report.extensions.append(Extension(child, in: name))
                        continue
                    }
                    let local = child.name.local
                    if many.contains(local) || (once.contains(local) && children[local] == nil) {
                        children[local, default: []].append(child)
                    } else {
                        report.omissions.append(Omission(child, in: name, reason: once.contains(local) ? .repeated : .unknown))
                    }
                }
            }
        }
    }

    extension RSS.Parse.Part {

        typealias Read<Value> = (W3C.XML.Element, inout RSS.Parse.Report) throws(RSS.Parse.Error) -> Value

        mutating func required<Value>(_ name: String, _ read: Read<Value>) throws(RSS.Parse.Error) -> Value {
            guard let child = children[name]?.first else { throw .missing(W3C.XML.Name(name), in: element.name) }
            return try read(child, &report)
        }

        mutating func optional<Value>(_ name: String, _ read: Read<Value>) -> Value? {
            all(name, read).first
        }

        mutating func all<Value>(_ name: String, _ read: Read<Value>) -> [Value] {
            guard let children = children[name] else { return [] }
            var values: [Value] = []
            values.reserveCapacity(children.count)
            for child in children {
                do throws(RSS.Parse.Error) {
                    values.append(try read(child, &report))
                } catch {
                    report.omissions.append(RSS.Parse.Omission(child, in: element.name, reason: .error(error)))
                }
            }
            return values
        }

        func attribute(_ name: String) throws(RSS.Parse.Error) -> String {
            guard let value = element.attribute(name) else {
                throw .attribute(W3C.XML.Name(name), of: element.name, value: nil)
            }
            return value
        }

        func attribute<Value, Failure: Swift::Error>(
            _ name: String,
            _ read: (String) throws(Failure) -> Value?
        ) throws(RSS.Parse.Error) -> Value {
            let text = try attribute(name)
            guard let value = RSS.Parse.value(text, read) else {
                throw .attribute(W3C.XML.Name(name), of: element.name, value: text)
            }
            return value
        }

        func refusable<Value>(_ make: () throws(RSS.Error) -> Value) throws(RSS.Parse.Error) -> Value {
            do throws(RSS.Error) {
                return try make()
            } catch {
                throw .refused(element.name, error)
            }
        }
    }
#endif
