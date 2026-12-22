import LLVM_Triple
import Testing

@Suite
struct `LLVM.Triple Tests` {
    @Test(arguments: [
        "x86_64-unknown-linux-gnu",
        "aarch64-unknown-linux-gnu",
        "arm64-apple-macosx15.0",
        "x86_64-swift-linux-musl",
        "wasm32-unknown-wasi",
        "x86_64-pc-windows-msvc",
        "armv7-unknown-linux-gnueabihf",
    ])
    func `parses and prints back exactly`(text: String) throws {
        #expect(try LLVM.Triple(text).description == text)
    }

    @Test
    func `stores its components`() throws {
        let triple = try LLVM.Triple("arm64-apple-macosx15.0")
        #expect(triple.architecture.rawValue == "arm64")
        #expect(triple.vendor.rawValue == "apple")
        #expect(triple.operatingSystem.name == "macosx")
        #expect(triple.operatingSystem.version?.rawValue == "15.0")
        #expect(triple.environment == nil)

        let linux = try LLVM.Triple("x86_64-unknown-linux-gnu")
        #expect(linux.operatingSystem.name == "linux")
        #expect(linux.operatingSystem.version == nil)
        #expect(linux.environment?.rawValue == "gnu")
    }

    @Test
    func `builds from components`() throws {
        let triple = LLVM.Triple(
            architecture: try .init("x86_64"),
            vendor: try .init("swift"),
            operatingSystem: try .init(name: "linux"),
            environment: try .init("musl")
        )
        #expect(triple.description == "x86_64-swift-linux-musl")
    }

    @Test(arguments: ["", "x86_64", "x86_64-linux", "a-b-c-d-e", "x86_64--linux", "x86 64-pc-linux", "x86_64-pc-linux-"])
    func `refuses malformed text`(text: String) {
        #expect(throws: LLVM.Triple.Error.self) { try LLVM.Triple(text) }
        #expect(LLVM.Triple(rawValue: text) == nil)
    }

    @Test
    func `names the failing component`() {
        #expect(throws: LLVM.Triple.Error.components("x86_64-linux")) { try LLVM.Triple("x86_64-linux") }
        #expect(throws: LLVM.Triple.Error.vendor(.invalid(""))) { try LLVM.Triple("x86_64--linux") }
        #expect(throws: LLVM.Triple.Error.environment(.invalid(""))) { try LLVM.Triple("x86_64-pc-linux-") }
    }
}

extension `LLVM.Triple Tests` {
    @Test
    func `gives a component from the text it is written as, and refuses other text`() {
        #expect(LLVM.Triple.Architecture(rawValue: "aarch64")?.rawValue == "aarch64")
        #expect(LLVM.Triple.Vendor(rawValue: "apple")?.rawValue == "apple")
        #expect(LLVM.Triple.Environment(rawValue: "gnu")?.rawValue == "gnu")
        #expect(LLVM.Triple.Architecture(rawValue: "a-b") == nil)
        #expect(LLVM.Triple.Vendor(rawValue: "") == nil)
        #expect(LLVM.Triple.Environment(rawValue: "g nu") == nil)
    }

    @Test
    func `writes an operating system with its version`() {
        let macOS = LLVM.Triple.OperatingSystem(rawValue: "macosx15.0")
        #expect(macOS?.name == "macosx")
        #expect(macOS?.rawValue == "macosx15.0")
        #expect(macOS?.description == "macosx15.0")
        #expect(LLVM.Triple.OperatingSystem(rawValue: "linux")?.description == "linux")
        #expect(LLVM.Triple.OperatingSystem(rawValue: "mac os") == nil)
    }
}
