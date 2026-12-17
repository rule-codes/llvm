extension LLVM.Triple.OperatingSystem.Version {
    @frozen public enum Error: Swift::Error, Sendable, Equatable {
        case invalid(String)
    }
}
