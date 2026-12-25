public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoteShardInfo: Hashable, Sendable, JSON.Coded {
        public var shardId: UInt32
        public var peerId: UInt64
        public var state: Qdrant.RemoteShardInfo.State
        public var shardKey: Qdrant.RemoteShardInfo.ShardKey?

        public init(shardId: UInt32, peerId: UInt64, state: Qdrant.RemoteShardInfo.State, shardKey: Qdrant.RemoteShardInfo.ShardKey? = nil) {
            self.shardId = shardId
            self.peerId = peerId
            self.state = state
            self.shardKey = shardKey
        }
    }
}

extension Qdrant.RemoteShardInfo.ShardKey {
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

extension Qdrant.RemoteShardInfo.State {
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

extension Qdrant.RemoteShardInfo {
    public enum ShardKey: Hashable, Sendable, JSON.Coded {
        indirect case shardKey(Qdrant.ShardKey)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.RemoteShardInfo {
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
