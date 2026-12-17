extension LLVM.Triple {

    @frozen public struct OperatingSystem: Sendable, Equatable, Hashable, RawRepresentable {
        public let name: String
        public let version: String?

        public init(_ rawValue: String) throws(Error) {
            guard LLVM.Triple.isComponent(rawValue) else {
                throw .invalid(rawValue)
            }
            let bytes = Array(rawValue.utf8)
            guard let start = bytes.firstIndex(where: { (48...57).contains($0) }) else {
                self.name = rawValue
                self.version = nil
                return
            }
            let version = bytes[start...]
            guard
                start > 0,
                version.allSatisfy({ (48...57).contains($0) || $0 == 46 }),
                version.last != 46
            else {
                self.name = rawValue
                self.version = nil
                return
            }
            self.name = String(decoding: bytes[..<start], as: UTF8.self)
            self.version = String(decoding: version, as: UTF8.self)
        }

        public init(name: String, version: String? = nil) throws(Error) {
            try self.init(name + (version ?? ""))
            guard self.name == name, self.version == version else {
                throw .invalid(name + (version ?? ""))
            }
        }

        public init?(rawValue: String) {
            do throws(Error) {
                try self.init(rawValue)
            } catch {
                return nil
            }
        }

        public var rawValue: String { name + (version ?? "") }
    }
}

extension LLVM.Triple.OperatingSystem: CustomStringConvertible {
    public var description: String { rawValue }
}
