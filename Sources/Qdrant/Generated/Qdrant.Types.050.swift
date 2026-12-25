public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelemetryData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var collections: Qdrant.CollectionsTelemetry
        public var app: Qdrant.TelemetryData.App?
        public var cluster: Qdrant.TelemetryData.Cluster?
        public var requests: Qdrant.TelemetryData.Requests?
        public var memory: Qdrant.TelemetryData.Memory?
        public var hardware: Qdrant.TelemetryData.Hardware?
        public var searchPool: Qdrant.TelemetryData.SearchPool?
        public var quota: Qdrant.TelemetryData.Quota?

        public init(
            id: String,
            collections: Qdrant.CollectionsTelemetry,
            app: Qdrant.TelemetryData.App? = nil,
            cluster: Qdrant.TelemetryData.Cluster? = nil,
            requests: Qdrant.TelemetryData.Requests? = nil,
            memory: Qdrant.TelemetryData.Memory? = nil,
            hardware: Qdrant.TelemetryData.Hardware? = nil,
            searchPool: Qdrant.TelemetryData.SearchPool? = nil,
            quota: Qdrant.TelemetryData.Quota? = nil
        ) {
            self.id = id
            self.collections = collections
            self.app = app
            self.cluster = cluster
            self.requests = requests
            self.memory = memory
            self.hardware = hardware
            self.searchPool = searchPool
            self.quota = quota
        }
    }
}

extension Qdrant.TelemetryData {
    public enum App: Hashable, Sendable, JSON.Coded {
        indirect case appBuildTelemetry(Qdrant.AppBuildTelemetry)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["name", "startup", "version"]) { return .appBuildTelemetry(try Qdrant.AppBuildTelemetry.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .appBuildTelemetry(let value): try Qdrant.AppBuildTelemetry.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.TelemetryData {
    public enum Cluster: Hashable, Sendable, JSON.Coded {
        indirect case clusterTelemetry(Qdrant.ClusterTelemetry)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["enabled"]) { return .clusterTelemetry(try Qdrant.ClusterTelemetry.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .clusterTelemetry(let value): try Qdrant.ClusterTelemetry.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.TelemetryData {
    public enum Requests: Hashable, Sendable, JSON.Coded {
        indirect case requestsTelemetry(Qdrant.RequestsTelemetry)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["grpc", "rest"]) { return .requestsTelemetry(try Qdrant.RequestsTelemetry.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .requestsTelemetry(let value): try Qdrant.RequestsTelemetry.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.TelemetryData {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case memoryTelemetry(Qdrant.MemoryTelemetry)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["active_bytes", "allocated_bytes", "metadata_bytes", "resident_bytes", "retained_bytes"]) {
                        return .memoryTelemetry(try Qdrant.MemoryTelemetry.coder.parse(json: json))
                    }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .memoryTelemetry(let value): try Qdrant.MemoryTelemetry.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.TelemetryData {
    public enum Hardware: Hashable, Sendable, JSON.Coded {
        indirect case hardwareTelemetry(Qdrant.HardwareTelemetry)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["collection_data"]) { return .hardwareTelemetry(try Qdrant.HardwareTelemetry.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .hardwareTelemetry(let value): try Qdrant.HardwareTelemetry.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.TelemetryData {
    public enum SearchPool: Hashable, Sendable, JSON.Coded {
        indirect case searchThreadPoolTelemetry(Qdrant.SearchThreadPoolTelemetry)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["high_cpu_threads", "high_io_threads", "mode"]) {
                        return .searchThreadPoolTelemetry(try Qdrant.SearchThreadPoolTelemetry.coder.parse(json: json))
                    }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .searchThreadPoolTelemetry(let value): try Qdrant.SearchThreadPoolTelemetry.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.TelemetryData {
    public enum Quota: Hashable, Sendable, JSON.Coded {
        indirect case quotaTelemetry(Qdrant.QuotaTelemetry)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["config", "exceeded"]) { return .quotaTelemetry(try Qdrant.QuotaTelemetry.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .quotaTelemetry(let value): try Qdrant.QuotaTelemetry.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
