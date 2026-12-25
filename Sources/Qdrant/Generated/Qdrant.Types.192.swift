public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunningEnvironmentTelemetry: Hashable, Sendable, JSON.Coded {
        public var isDocker: Bool
        public var containerRuntime: Qdrant.RunningEnvironmentTelemetry.ContainerRuntime
        public var cpuFlags: String
        public var distribution: String?
        public var distributionVersion: String?
        public var cores: Int64?
        public var cpuCoresUsed: Double?
        public var ramSize: Int64?
        public var diskSize: Int64?
        public var cpuEndian: Qdrant.RunningEnvironmentTelemetry.CpuEndian?
        public var gpuDevices: [Qdrant.GpuDeviceTelemetry]?

        public init(
            isDocker: Bool,
            containerRuntime: Qdrant.RunningEnvironmentTelemetry.ContainerRuntime,
            cpuFlags: String,
            distribution: String? = nil,
            distributionVersion: String? = nil,
            cores: Int64? = nil,
            cpuCoresUsed: Double? = nil,
            ramSize: Int64? = nil,
            diskSize: Int64? = nil,
            cpuEndian: Qdrant.RunningEnvironmentTelemetry.CpuEndian? = nil,
            gpuDevices: [Qdrant.GpuDeviceTelemetry]? = nil
        ) {
            self.isDocker = isDocker
            self.containerRuntime = containerRuntime
            self.cpuFlags = cpuFlags
            self.distribution = distribution
            self.distributionVersion = distributionVersion
            self.cores = cores
            self.cpuCoresUsed = cpuCoresUsed
            self.ramSize = ramSize
            self.diskSize = diskSize
            self.cpuEndian = cpuEndian
            self.gpuDevices = gpuDevices
        }
    }
}

extension Qdrant.RunningEnvironmentTelemetry.CpuEndian {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case little
        case big
        case other
        case otherValue(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "little": .little
                case "big": .big
                case "other": .other
                default: .otherValue(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .little: "little"
            case .big: "big"
            case .other: "other"
            case .otherValue(let value): value
            }
        }
    }
}

extension Qdrant.RunningEnvironmentTelemetry {
    public enum ContainerRuntime: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case docker
        case kubernetes
        case other
        case otherValue(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "docker": .docker
                case "kubernetes": .kubernetes
                case "other": .other
                default: .otherValue(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .docker: "docker"
            case .kubernetes: "kubernetes"
            case .other: "other"
            case .otherValue(let value): value
            }
        }
    }
}

extension Qdrant.RunningEnvironmentTelemetry {
    public enum CpuEndian: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.RunningEnvironmentTelemetry.CpuEndian.Choice)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("little"), .string("big"), .string("other")].contains(json) {
                        return .choice(try Qdrant.RunningEnvironmentTelemetry.CpuEndian.Choice.coder.parse(json: json))
                    }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Qdrant.RunningEnvironmentTelemetry.CpuEndian.Choice.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
