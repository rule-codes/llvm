extension LLVM.Triple.Architecture {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalid(String)
    }
}

extension LLVM.Triple.Architecture.Error: Swift.Hashable {}
