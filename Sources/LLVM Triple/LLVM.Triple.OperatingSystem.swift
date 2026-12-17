extension LLVM.Triple {

    @frozen public struct OperatingSystem: Sendable, Equatable, Hashable, RawRepresentable {
        public let name: String
        public let version: Version?

        public init(_ rawValue: String) throws(Error) {
            guard LLVM.Triple.isComponent(rawValue) else {
                throw .invalid(rawValue)
            }
            let utf8 = rawValue.utf8
            guard
                let start = utf8.firstIndex(where: { (48...57).contains($0) }),
                start != utf8.startIndex,
                let version = Version(rawValue: String(rawValue[start...]))
            else {
                self.name = rawValue
                self.version = nil
                return
            }
            self.name = String(rawValue[..<start])
            self.version = version
        }

        public init(name: String, version: Version? = nil) throws(Error) {
            let text = name + (version?.description ?? "")
            try self.init(text)
            guard self.name == name, self.version == version else {
                throw .invalid(text)
            }
        }

        public init?(rawValue: String) {
            do throws(Error) {
                try self.init(rawValue)
            } catch {
                return nil
            }
        }
    }
}

extension LLVM.Triple.OperatingSystem: CustomStringConvertible {
    public var rawValue: String { name + (version?.description ?? "") }

    public var description: String { rawValue }
}
