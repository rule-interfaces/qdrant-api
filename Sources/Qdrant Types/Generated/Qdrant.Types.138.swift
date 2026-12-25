public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateShardingKey: Hashable, Sendable, JSON.Coded {
        public var shardKey: Qdrant.ShardKey
        public var shardsNumber: UInt32?
        public var replicationFactor: UInt32?
        public var placement: [UInt64]?
        public var initialState: Qdrant.CreateShardingKey.InitialState?

        public init(shardKey: Qdrant.ShardKey, shardsNumber: UInt32? = nil, replicationFactor: UInt32? = nil, placement: [UInt64]? = nil, initialState: Qdrant.CreateShardingKey.InitialState? = nil) {
            self.shardKey = shardKey
            self.shardsNumber = shardsNumber
            self.replicationFactor = replicationFactor
            self.placement = placement
            self.initialState = initialState
        }
    }
}

extension Qdrant.CreateShardingKey.InitialState.Choice {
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

extension Qdrant.CreateShardingKey.InitialState {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("Active"),
                        .string("Dead"),
                        .string("Partial"),
                        .string("Initializing"),
                        .string("Listener"),
                        .string("PartialSnapshot"),
                        .string("Recovery"),
                        .string("Resharding"),
                        .string("ReshardingScaleDown"),
                        .string("ActiveRead"),
                        .string("ManualRecovery"),
                    ].contains(json)
                {
                    return .choice(try Qdrant.CreateShardingKey.InitialState.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.CreateShardingKey.InitialState.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.CreateShardingKey.InitialState {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Qdrant.CreateShardingKey {
    public enum InitialState: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.CreateShardingKey.InitialState.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
