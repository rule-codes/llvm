extension LLVM.Triple.Vendor {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalid(String)
    }
}

extension LLVM.Triple.Vendor.Error: Swift.Hashable {}
