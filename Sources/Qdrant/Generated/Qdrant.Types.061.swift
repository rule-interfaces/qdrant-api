public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalShardInfo: Hashable, Sendable, JSON.Coded {
        public var shardId: Int64
        public var pointsCount: Int64
        public var state: Qdrant.LocalShardInfo.State
        public var shardKey: Qdrant.LocalShardInfo.ShardKey?

        public init(shardId: Int64, pointsCount: Int64, state: Qdrant.LocalShardInfo.State, shardKey: Qdrant.LocalShardInfo.ShardKey? = nil) {
            self.shardId = shardId
            self.pointsCount = pointsCount
            self.state = state
            self.shardKey = shardKey
        }
    }
}

extension Qdrant.LocalShardInfo {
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

extension Qdrant.LocalShardInfo {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable {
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
