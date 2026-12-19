extension LLVM {

    @frozen public struct Triple: Sendable, Equatable, Hashable, RawRepresentable {
        public let architecture: Architecture
        public let vendor: Vendor
        public let operatingSystem: OperatingSystem
        public let environment: Environment?

        public init(
            architecture: Architecture,
            vendor: Vendor,
            operatingSystem: OperatingSystem,
            environment: Environment? = nil
        ) {
            self.architecture = architecture
            self.vendor = vendor
            self.operatingSystem = operatingSystem
            self.environment = environment
        }

        public init(_ rawValue: String) throws(Error) {
            let utf8 = rawValue.utf8
            let dash = UInt8(ascii: "-")
            guard
                let first = utf8.firstIndex(of: dash),
                let second = utf8[utf8.index(after: first)...].firstIndex(of: dash)
            else {
                throw .components(rawValue)
            }
            let afterSecond = utf8.index(after: second)
            let third = utf8[afterSecond...].firstIndex(of: dash)
            if let third, utf8[utf8.index(after: third)...].contains(dash) {
                throw .components(rawValue)
            }
            do throws(Architecture.Error) {
                self.architecture = try Architecture(String(rawValue[..<first]))
            } catch {
                throw .architecture(error)
            }
            do throws(Vendor.Error) {
                self.vendor = try Vendor(String(rawValue[utf8.index(after: first)..<second]))
            } catch {
                throw .vendor(error)
            }
            do throws(OperatingSystem.Error) {
                self.operatingSystem = try OperatingSystem(String(rawValue[afterSecond..<(third ?? utf8.endIndex)]))
            } catch {
                throw .operatingSystem(error)
            }
            guard let third else {
                self.environment = nil
                return
            }
            do throws(Environment.Error) {
                self.environment = try Environment(String(rawValue[utf8.index(after: third)...]))
            } catch {
                throw .environment(error)
            }
        }

        public init?(rawValue: String) {
            do throws(Error) {
                try self.init(rawValue)
            } catch {
                return nil
            }
        }
    }
}

extension LLVM.Triple: CustomStringConvertible {
    public var rawValue: String {
        let os = operatingSystem
        var capacity = architecture.description.utf8.count + vendor.description.utf8.count + os.name.utf8.count + 2
        if let version = os.version { capacity += version.description.utf8.count }
        if let environment { capacity += environment.description.utf8.count + 1 }
        var result = ""
        result.reserveCapacity(capacity)
        result += architecture.description
        result += "-"
        result += vendor.description
        result += "-"
        result += os.name
        if let version = os.version { result += version.description }
        if let environment {
            result += "-"
            result += environment.description
        }
        return result
    }

    public var description: String { rawValue }
}
