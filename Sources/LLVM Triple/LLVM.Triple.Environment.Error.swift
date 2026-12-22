extension LLVM.Triple.Environment {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalid(String)
    }
}

extension LLVM.Triple.Environment.Error: Swift.Hashable {}
