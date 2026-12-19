#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import LLVM
    import LLVM_Triple
    import Testing

    extension Allocations {
        static let triple: LLVM.Triple = {
            guard let triple = LLVM.Triple(rawValue: "aarch64-apple-macosx15.0-simulator") else {
                fatalError("the triple of the count does not parse")
            }
            return triple
        }()

        @Test
        func `Triple components by hand`() {
            let architecture = Self.triple.architecture
            let vendor = Self.triple.vendor
            let operatingSystem = Self.triple.operatingSystem
            let environment = Self.triple.environment!
            let version = Self.triple.operatingSystem.version!
            Self.record("LLVM.Triple.Architecture.description", expected: 0) {
                Benchmark.consume(architecture.description)
            }
            Self.record("LLVM.Triple.Vendor.description", expected: 0) {
                Benchmark.consume(vendor.description)
            }
            Self.record("LLVM.Triple.Environment.description", expected: 0) {
                Benchmark.consume(environment.description)
            }
            Self.record("LLVM.Triple.OperatingSystem.Version.description", expected: 0) {
                Benchmark.consume(version.description)
            }
            Self.record("LLVM.Triple.OperatingSystem.description", expected: 1) {
                Benchmark.consume(operatingSystem.description)
            }
            Self.record("LLVM.Triple.OperatingSystem.rawValue", expected: 1) {
                Benchmark.consume(operatingSystem.rawValue)
            }
        }

        @Test
        func `Triple text by hand`() {
            let triple = Self.triple
            Self.record("LLVM.Triple.description", expected: 1) {
                Benchmark.consume(triple.description)
            }
            Self.record("LLVM.Triple.rawValue", expected: 1) {
                Benchmark.consume(triple.rawValue)
            }
            let architecture = triple.architecture
            let vendor = triple.vendor
            let operatingSystem = triple.operatingSystem
            Self.record("LLVM.Triple.init(architecture:vendor:operatingSystem:environment:)", expected: 0) {
                Benchmark.consume(
                    LLVM.Triple(
                        architecture: architecture,
                        vendor: vendor,
                        operatingSystem: operatingSystem
                    )
                )
            }
        }
    }
#endif
