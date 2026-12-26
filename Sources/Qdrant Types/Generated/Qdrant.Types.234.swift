public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributedReplicaTelemetry: Hashable, Sendable, JSON.Coded {
        public var peerId: UInt64
        public var state: Qdrant.DistributedReplicaTelemetry.State
        public var status: Qdrant.DistributedReplicaTelemetry.Status?
        public var totalOptimizedPoints: UInt?
        public var vectorsSizeBytes: UInt?
        public var payloadsSizeBytes: UInt?
        public var numPoints: UInt?
        public var numVectors: UInt?
        public var numVectorsByName: [String: UInt]?
        public var shardCleaningStatus: Qdrant.DistributedReplicaTelemetry.ShardCleaningStatus?
        public var partialSnapshot: Qdrant.DistributedReplicaTelemetry.PartialSnapshot?
        public var history: Qdrant.DistributedReplicaTelemetry.History?

        public init(
            peerId: UInt64,
            state: Qdrant.DistributedReplicaTelemetry.State,
            status: Qdrant.DistributedReplicaTelemetry.Status? = nil,
            totalOptimizedPoints: UInt? = nil,
            vectorsSizeBytes: UInt? = nil,
            payloadsSizeBytes: UInt? = nil,
            numPoints: UInt? = nil,
            numVectors: UInt? = nil,
            numVectorsByName: [String: UInt]? = nil,
            shardCleaningStatus: Qdrant.DistributedReplicaTelemetry.ShardCleaningStatus? = nil,
            partialSnapshot: Qdrant.DistributedReplicaTelemetry.PartialSnapshot? = nil,
            history: Qdrant.DistributedReplicaTelemetry.History? = nil
        ) {
            self.peerId = peerId
            self.state = state
            self.status = status
            self.totalOptimizedPoints = totalOptimizedPoints
            self.vectorsSizeBytes = vectorsSizeBytes
            self.payloadsSizeBytes = payloadsSizeBytes
            self.numPoints = numPoints
            self.numVectors = numVectors
            self.numVectorsByName = numVectorsByName
            self.shardCleaningStatus = shardCleaningStatus
            self.partialSnapshot = partialSnapshot
            self.history = history
        }
    }
}

extension Qdrant.DistributedReplicaTelemetry.State {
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

    public var rawValue: String { description }

    public var description: String {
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

extension Qdrant.DistributedReplicaTelemetry.Status.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "green": .green
            case "yellow": .yellow
            case "grey": .grey
            case "red": .red
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .green: "green"
        case .yellow: "yellow"
        case .grey: "grey"
        case .red: "red"
        case .other(let value): value
        }
    }
}

extension Qdrant.DistributedReplicaTelemetry.Status {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("green"), .string("yellow"), .string("grey"), .string("red")].contains(json) {
                    return .choice(try Qdrant.DistributedReplicaTelemetry.Status.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.DistributedReplicaTelemetry.Status.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.DistributedReplicaTelemetry.Status {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case green
        case yellow
        case grey
        case red
        case other(String)
    }
}

extension Qdrant.DistributedReplicaTelemetry.ShardCleaningStatus {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .shardCleanStatusTelemetry(try Qdrant.ShardCleanStatusTelemetry.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .shardCleanStatusTelemetry(let value): try Qdrant.ShardCleanStatusTelemetry.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.DistributedReplicaTelemetry.PartialSnapshot {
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

extension Qdrant.DistributedReplicaTelemetry.History {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Qdrant.has(json, ["generations", "version"]) { return .shardHistory(try Qdrant.ShardHistory.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .shardHistory(let value): try Qdrant.ShardHistory.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.DistributedReplicaTelemetry {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
    }
}

extension Qdrant.DistributedReplicaTelemetry {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.DistributedReplicaTelemetry.Status.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.DistributedReplicaTelemetry {
    public enum ShardCleaningStatus: Hashable, Sendable, JSON.Coded {
        indirect case shardCleanStatusTelemetry(Qdrant.ShardCleanStatusTelemetry)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.DistributedReplicaTelemetry {
    public enum PartialSnapshot: Hashable, Sendable, JSON.Coded {
        indirect case partialSnapshotTelemetry(Qdrant.PartialSnapshotTelemetry)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.DistributedReplicaTelemetry {
    public enum History: Hashable, Sendable, JSON.Coded {
        indirect case shardHistory(Qdrant.ShardHistory)
        indirect case any(JSON)
        case other(JSON)
    }
}
