public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReshardingTelemetry: Hashable, Sendable, JSON.Coded {
        public var stage: Qdrant.ReshardingTelemetry.Stage
        public var direction: Qdrant.ReshardingTelemetry.Direction
        public var shardId: Int64
        public var peerId: Int64
        public var uuid: String
        public var shardKey: Qdrant.ReshardingTelemetry.ShardKey?

        public init(
            stage: Qdrant.ReshardingTelemetry.Stage,
            direction: Qdrant.ReshardingTelemetry.Direction,
            shardId: Int64,
            peerId: Int64,
            uuid: String,
            shardKey: Qdrant.ReshardingTelemetry.ShardKey? = nil
        ) {
            self.stage = stage
            self.direction = direction
            self.shardId = shardId
            self.peerId = peerId
            self.uuid = uuid
            self.shardKey = shardKey
        }
    }
}

extension Qdrant.ReshardingTelemetry {
    public enum Stage: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case migratingPoints
        case readHashRingCommitted
        case writeHashRingCommitted
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "migrating_points": .migratingPoints
                case "read_hash_ring_committed": .readHashRingCommitted
                case "write_hash_ring_committed": .writeHashRingCommitted
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .migratingPoints: "migrating_points"
            case .readHashRingCommitted: "read_hash_ring_committed"
            case .writeHashRingCommitted: "write_hash_ring_committed"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.ReshardingTelemetry {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case up
        case down
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "up": .up
                case "down": .down
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .up: "up"
            case .down: "down"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.ReshardingTelemetry {
    public enum ShardKey: Hashable, Sendable, JSON.Coded {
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
