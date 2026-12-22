extension LLVM.Triple.OperatingSystem.Version {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalid(String)
    }
}

extension LLVM.Triple.OperatingSystem.Version.Error: Swift.Hashable {}
