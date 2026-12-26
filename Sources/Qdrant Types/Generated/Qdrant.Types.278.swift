public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReshardingTelemetry: Hashable, Sendable, JSON.Coded {
        public var stage: Qdrant.ReshardingTelemetry.Stage
        public var direction: Qdrant.ReshardingTelemetry.Direction
        public var shardId: UInt32
        public var peerId: UInt64
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var shardKey: Qdrant.ReshardingTelemetry.ShardKey?

        public init(
            stage: Qdrant.ReshardingTelemetry.Stage,
            direction: Qdrant.ReshardingTelemetry.Direction,
            shardId: UInt32,
            peerId: UInt64,
            uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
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

extension Qdrant.ReshardingTelemetry.Stage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "migrating_points": .migratingPoints
            case "read_hash_ring_committed": .readHashRingCommitted
            case "write_hash_ring_committed": .writeHashRingCommitted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .migratingPoints: "migrating_points"
        case .readHashRingCommitted: "read_hash_ring_committed"
        case .writeHashRingCommitted: "write_hash_ring_committed"
        case .other(let value): value
        }
    }
}

extension Qdrant.ReshardingTelemetry.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "up": .up
            case "down": .down
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .up: "up"
        case .down: "down"
        case .other(let value): value
        }
    }
}

extension Qdrant.ReshardingTelemetry.ShardKey {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .shardKey(try Qdrant.ShardKey.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .shardKey(let value): try Qdrant.ShardKey.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.ReshardingTelemetry {
    public enum Stage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case migratingPoints
        case readHashRingCommitted
        case writeHashRingCommitted
        case other(String)
    }
}

extension Qdrant.ReshardingTelemetry {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case up
        case down
        case other(String)
    }
}

extension Qdrant.ReshardingTelemetry {
    public enum ShardKey: Hashable, Sendable, JSON.Coded {
        indirect case shardKey(Qdrant.ShardKey)
        indirect case any(JSON)
        case other(JSON)
    }
}
