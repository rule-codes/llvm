extension LLVM.Triple {
    @frozen public enum Error: Swift::Error, Equatable {
        case components(String)
        case architecture(Architecture.Error)
        case vendor(Vendor.Error)
        case operatingSystem(OperatingSystem.Error)
        case environment(Environment.Error)
    }
}

extension LLVM.Triple.Error: Swift.Hashable {}
