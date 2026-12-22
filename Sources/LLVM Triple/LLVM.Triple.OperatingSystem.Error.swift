extension LLVM.Triple.OperatingSystem {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalid(String)
    }
}

extension LLVM.Triple.OperatingSystem.Error: Swift.Hashable {}
