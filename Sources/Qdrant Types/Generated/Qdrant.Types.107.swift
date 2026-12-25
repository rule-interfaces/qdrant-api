public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBuildTelemetry: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var version: String
        public var startup: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var features: Qdrant.AppBuildTelemetry.Features?
        public var runtimeFeatures: Qdrant.AppBuildTelemetry.RuntimeFeatures?
        public var lowMemoryMode: Qdrant.AppBuildTelemetry.LowMemoryMode?
        public var hnswGlobalConfig: Qdrant.AppBuildTelemetry.HnswGlobalConfig?
        public var system: Qdrant.AppBuildTelemetry.System?
        public var jwtRbac: Bool?
        public var hideJwtDashboard: Bool?
        public var audit: Qdrant.AppBuildTelemetry.Audit?

        public init(
            name: String,
            version: String,
            startup: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            features: Qdrant.AppBuildTelemetry.Features? = nil,
            runtimeFeatures: Qdrant.AppBuildTelemetry.RuntimeFeatures? = nil,
            lowMemoryMode: Qdrant.AppBuildTelemetry.LowMemoryMode? = nil,
            hnswGlobalConfig: Qdrant.AppBuildTelemetry.HnswGlobalConfig? = nil,
            system: Qdrant.AppBuildTelemetry.System? = nil,
            jwtRbac: Bool? = nil,
            hideJwtDashboard: Bool? = nil,
            audit: Qdrant.AppBuildTelemetry.Audit? = nil
        ) {
            self.name = name
            self.version = version
            self.startup = startup
            self.features = features
            self.runtimeFeatures = runtimeFeatures
            self.lowMemoryMode = lowMemoryMode
            self.hnswGlobalConfig = hnswGlobalConfig
            self.system = system
            self.jwtRbac = jwtRbac
            self.hideJwtDashboard = hideJwtDashboard
            self.audit = audit
        }
    }
}

extension Qdrant.AppBuildTelemetry.Features {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Qdrant.has(json, ["debug", "gpu", "recovery_mode", "rocksdb", "service_debug_feature", "staging"]) {
                    return .appFeaturesTelemetry(try Qdrant.AppFeaturesTelemetry.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appFeaturesTelemetry(let value): try Qdrant.AppFeaturesTelemetry.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.AppBuildTelemetry.RuntimeFeatures {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .featureFlags(try Qdrant.FeatureFlags.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .featureFlags(let value): try Qdrant.FeatureFlags.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.AppBuildTelemetry.LowMemoryMode {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .lowMemoryMode(try Qdrant.LowMemoryMode.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .lowMemoryMode(let value): try Qdrant.LowMemoryMode.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.AppBuildTelemetry.HnswGlobalConfig {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .hnswGlobalConfig(try Qdrant.HnswGlobalConfig.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hnswGlobalConfig(let value): try Qdrant.HnswGlobalConfig.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.AppBuildTelemetry.System {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Qdrant.has(json, ["container_runtime", "cpu_flags", "is_docker"]) {
                    return .runningEnvironmentTelemetry(try Qdrant.RunningEnvironmentTelemetry.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .runningEnvironmentTelemetry(let value): try Qdrant.RunningEnvironmentTelemetry.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.AppBuildTelemetry.Audit {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Qdrant.has(json, ["dir", "log_api", "max_log_files", "output", "rotation", "trust_forwarded_headers"]) {
                    return .auditTelemetry(try Qdrant.AuditTelemetry.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auditTelemetry(let value): try Qdrant.AuditTelemetry.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.AppBuildTelemetry {
    public enum Features: Hashable, Sendable, JSON.Coded {
        indirect case appFeaturesTelemetry(Qdrant.AppFeaturesTelemetry)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.AppBuildTelemetry {
    public enum RuntimeFeatures: Hashable, Sendable, JSON.Coded {
        indirect case featureFlags(Qdrant.FeatureFlags)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.AppBuildTelemetry {
    public enum LowMemoryMode: Hashable, Sendable, JSON.Coded {
        indirect case lowMemoryMode(Qdrant.LowMemoryMode)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.AppBuildTelemetry {
    public enum HnswGlobalConfig: Hashable, Sendable, JSON.Coded {
        indirect case hnswGlobalConfig(Qdrant.HnswGlobalConfig)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.AppBuildTelemetry {
    public enum System: Hashable, Sendable, JSON.Coded {
        indirect case runningEnvironmentTelemetry(Qdrant.RunningEnvironmentTelemetry)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.AppBuildTelemetry {
    public enum Audit: Hashable, Sendable, JSON.Coded {
        indirect case auditTelemetry(Qdrant.AuditTelemetry)
        indirect case any(JSON)
        case other(JSON)
    }
}
