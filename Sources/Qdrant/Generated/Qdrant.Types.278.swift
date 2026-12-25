public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicaSetTelemetry: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var remote: [Qdrant.RemoteShardTelemetry]
        public var replicateStates: [String: Qdrant.ReplicaSetTelemetry.ReplicateStates]
        public var key: Qdrant.ReplicaSetTelemetry.Key?
        public var local: Qdrant.ReplicaSetTelemetry.Local?
        public var partialSnapshot: Qdrant.ReplicaSetTelemetry.PartialSnapshot?

        public init(
            id: Int64,
            remote: [Qdrant.RemoteShardTelemetry],
            replicateStates: [String: Qdrant.ReplicaSetTelemetry.ReplicateStates],
            key: Qdrant.ReplicaSetTelemetry.Key? = nil,
            local: Qdrant.ReplicaSetTelemetry.Local? = nil,
            partialSnapshot: Qdrant.ReplicaSetTelemetry.PartialSnapshot? = nil
        ) {
            self.id = id
            self.remote = remote
            self.replicateStates = replicateStates
            self.key = key
            self.local = local
            self.partialSnapshot = partialSnapshot
        }
    }
}

extension Qdrant.ReplicaSetTelemetry {
    public enum Key: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.ShardKey)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.ShardKey.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.ShardKey.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.ReplicaSetTelemetry {
    public enum Local: Hashable, Sendable, JSON.Coded {
        indirect case localShardTelemetry(Qdrant.LocalShardTelemetry)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["total_optimized_points"]) { return .localShardTelemetry(try Qdrant.LocalShardTelemetry.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .localShardTelemetry(let value): try Qdrant.LocalShardTelemetry.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.ReplicaSetTelemetry {
    public enum ReplicateStates: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case active
        case dead
        case partial
        case initializing
        case listener
        case partialSnapshot
        case recovery
        case resharding
        case reshardingScaleDown
        case activeRead
        case manualRecovery
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "Active": .active
                case "Dead": .dead
                case "Partial": .partial
                case "Initializing": .initializing
                case "Listener": .listener
                case "PartialSnapshot": .partialSnapshot
                case "Recovery": .recovery
                case "Resharding": .resharding
                case "ReshardingScaleDown": .reshardingScaleDown
                case "ActiveRead": .activeRead
                case "ManualRecovery": .manualRecovery
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .active: "Active"
            case .dead: "Dead"
            case .partial: "Partial"
            case .initializing: "Initializing"
            case .listener: "Listener"
            case .partialSnapshot: "PartialSnapshot"
            case .recovery: "Recovery"
            case .resharding: "Resharding"
            case .reshardingScaleDown: "ReshardingScaleDown"
            case .activeRead: "ActiveRead"
            case .manualRecovery: "ManualRecovery"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.ReplicaSetTelemetry {
    public enum PartialSnapshot: Hashable, Sendable, JSON.Coded {
        indirect case partialSnapshotTelemetry(Qdrant.PartialSnapshotTelemetry)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["is_recovering", "ongoing_create_snapshot_requests", "recovery_timestamp"]) {
                        return .partialSnapshotTelemetry(try Qdrant.PartialSnapshotTelemetry.coder.parse(json: json))
                    }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .partialSnapshotTelemetry(let value): try Qdrant.PartialSnapshotTelemetry.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
