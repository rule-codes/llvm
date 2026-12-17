extension LLVM.Triple.Environment {
    @frozen public enum Error: Swift::Error, Sendable, Equatable {
        case invalid(String)
    }
}
