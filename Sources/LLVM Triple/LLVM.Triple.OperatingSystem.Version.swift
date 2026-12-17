extension LLVM.Triple.OperatingSystem {

    @frozen public struct Version: Sendable, Equatable, Hashable, RawRepresentable {
        public let rawValue: String

        public init(_ rawValue: String) throws(Error) {
            guard
                rawValue.utf8.first.map({ (48...57).contains($0) }) == true,
                rawValue.utf8.last != 46,
                rawValue.utf8.allSatisfy({ (48...57).contains($0) || $0 == 46 })
            else {
                throw .invalid(rawValue)
            }
            self.rawValue = rawValue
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

extension LLVM.Triple.OperatingSystem.Version: CustomStringConvertible {
    public var description: String { rawValue }
}
