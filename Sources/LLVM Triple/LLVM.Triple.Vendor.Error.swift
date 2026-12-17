extension LLVM.Triple.Vendor {
    @frozen public enum Error: Swift::Error, Sendable, Equatable {
        case invalid(String)
    }
}
