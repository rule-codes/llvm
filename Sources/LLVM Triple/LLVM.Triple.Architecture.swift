extension LLVM.Triple {

    @frozen public struct Architecture: Sendable, Equatable, Hashable, RawRepresentable {
        public let rawValue: String

        public init(_ rawValue: String) throws(Error) {
            guard LLVM.Triple.isComponent(rawValue) else {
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

extension LLVM.Triple.Architecture: CustomStringConvertible {
    public var description: String { rawValue }
}
