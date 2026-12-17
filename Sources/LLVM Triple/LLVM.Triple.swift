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
            let parts = rawValue.split(separator: "-", omittingEmptySubsequences: false).map(String.init)
            guard parts.count == 3 || parts.count == 4 else {
                throw .components(rawValue)
            }
            do throws(Architecture.Error) {
                self.architecture = try Architecture(parts[0])
            } catch {
                throw .architecture(error)
            }
            do throws(Vendor.Error) {
                self.vendor = try Vendor(parts[1])
            } catch {
                throw .vendor(error)
            }
            do throws(OperatingSystem.Error) {
                self.operatingSystem = try OperatingSystem(parts[2])
            } catch {
                throw .operatingSystem(error)
            }
            guard parts.count == 4 else {
                self.environment = nil
                return
            }
            do throws(Environment.Error) {
                self.environment = try Environment(parts[3])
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

        public var rawValue: String {
            let base = "\(architecture)-\(vendor)-\(operatingSystem)"
            guard let environment else { return base }
            return "\(base)-\(environment)"
        }
    }
}

extension LLVM.Triple: CustomStringConvertible {
    public var description: String { rawValue }
}
